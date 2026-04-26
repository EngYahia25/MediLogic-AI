"""
Expert System for Disease Diagnosis
Python Interface Layer — interface.py

Bridges Python ↔ SWI-Prolog via pyswip 0.3.x
Provides a rich dark-themed Tkinter GUI and an optional --cli mode.

NOTE on pyswip + Tkinter:
  pyswip patches Python's __repr__ at import time which can cause a
  RecursionError with Tkinter's internal repr calls.  We raise the
  recursion limit and initialise the Prolog engine lazily (after_idle)
  to keep the two libraries from conflicting.
"""

import os
import sys

import tkinter as tk
from tkinter import ttk, messagebox, scrolledtext

import os
import sys
from flask import Flask, render_template_string, jsonify, request
from pyswip import Prolog

# ─────────────────────────────────────────────────────────────────────────────
# PROLOG BRIDGE
# ─────────────────────────────────────────────────────────────────────────────
PROLOG_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "prolog")

prolog = Prolog()
# We must consult them in a logical order so rules and facts are loaded together
prolog.consult(os.path.join(PROLOG_DIR, "knowledge_base.pl"))
prolog.consult(os.path.join(PROLOG_DIR, "rules.pl"))
prolog.consult(os.path.join(PROLOG_DIR, "inference.pl"))


def _atom(val):
    return str(val)

def _list_atoms(val):
    if isinstance(val, list):
        return [_atom(v) for v in val]
    return [_atom(val)]

def reset_symptoms():
    list(prolog.query("retractall(symptom(_))"))

def assert_symptom(sym):
    list(prolog.query(f"assertz(symptom({sym}))"))

def get_all_symptoms():
    syms = []
    for sol in prolog.query("all_known_symptoms(S)"):
        syms = [_atom(s) for s in sol["S"]]
        break
    return sorted(syms)

def run_diagnosis():
    # Step 1: find every disease that matches current symptoms
    matched_map = {}
    for sol in prolog.query("disease(D, Matched)"):
        d = _atom(sol["D"])
        m = _list_atoms(sol["Matched"])
        matched_map[d] = m

    if not matched_map:
        return []

    results = []
    for disease, matched in matched_map.items():
        score = 0
        for sol in prolog.query(f"confidence({disease}, Score)"):
            score = int(sol["Score"])
            break

        explanation = "No explanation available."
        for sol in prolog.query(f"explanation({disease}, Expl)"):
            explanation = _atom(sol["Expl"])
            break

        treatment = []
        for sol in prolog.query(f"treatment({disease}, T)"):
            treatment = _list_atoms(sol["T"])
            break

        severity = "unknown"
        for sol in prolog.query(f"severity({disease}, Sev)"):
            severity = _atom(sol["Sev"])
            break

        results.append({
            "disease": disease.replace("_", " ").title(),
            "matched": [s.replace("_", " ").title() for s in matched],
            "score": score,
            "explanation": explanation,
            "treatment": treatment,
            "severity": severity,
        })

    results.sort(key=lambda r: r["score"], reverse=True)
    return results


# ─────────────────────────────────────────────────────────────────────────────
# FLASK WEB APP
# ─────────────────────────────────────────────────────────────────────────────
app = Flask(__name__)

HTML_TEMPLATE = """
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Disease Diagnosis Expert System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background-color: #0d1117; color: #e6edf3; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .card { background-color: #161b22; border: 1px solid #30363d; margin-bottom: 1rem; }
        .card-header { background-color: #1c2333; border-bottom: 1px solid #30363d; font-weight: bold; }
        .btn-primary { background-color: #3fb950; border-color: #3fb950; }
        .btn-primary:hover { background-color: #2ea043; border-color: #2ea043; }
        .btn-outline-danger { color: #f85149; border-color: #f85149; }
        .btn-outline-danger:hover { background-color: #f85149; color: white; }
        .form-check-input:checked { background-color: #58a6ff; border-color: #58a6ff; }
        .symptom-list { max-height: 60vh; overflow-y: auto; padding: 10px; background: #0d1117; border-radius: 5px; }
        .severity-mild { color: #3fb950; }
        .severity-moderate { color: #d29922; }
        .severity-high { color: #f0883e; }
        .severity-critical { color: #f85149; }
        .progress { height: 10px; background-color: #30363d; }
        .progress-bar { background-color: #d29922; }
        .treatment-list li { margin-bottom: 5px; }
        .explanation-box { background-color: #1c2333; padding: 15px; border-left: 4px solid #58a6ff; border-radius: 4px; }
    </style>
</head>
<body>
    <div class="container py-4">
        <div class="row mb-4">
            <div class="col-12 text-center">
                <h1 class="display-5 text-primary"><i class="fas fa-stethoscope"></i> Disease Diagnosis Expert System</h1>
                <p class="text-muted">Powered by Prolog Rule-Based Reasoning</p>
            </div>
        </div>

        <div class="row">
            <!-- Left Panel: Symptoms -->
            <div class="col-md-4">
                <div class="card">
                    <div class="card-header text-primary">
                        <i class="fas fa-list-check"></i> Select Symptoms
                    </div>
                    <div class="card-body">
                        <input type="text" id="searchInput" class="form-control mb-3 bg-dark text-light border-secondary" placeholder="Search symptoms...">
                        <div class="symptom-list" id="symptomContainer">
                            {% for sym in symptoms %}
                            <div class="form-check symptom-item">
                                <input class="form-check-input symptom-cb" type="checkbox" value="{{ sym }}" id="sym_{{ sym }}">
                                <label class="form-check-label" for="sym_{{ sym }}">
                                    {{ sym.replace('_', ' ').title() }}
                                </label>
                            </div>
                            {% endfor %}
                        </div>
                        <div class="mt-3 d-grid gap-2">
                            <button id="diagnoseBtn" class="btn btn-primary"><i class="fas fa-bolt"></i> Run Diagnosis</button>
                            <button id="clearBtn" class="btn btn-outline-danger"><i class="fas fa-undo"></i> Clear All</button>
                        </div>
                        <div class="mt-2 text-muted small text-center" id="countDisplay">0 symptoms selected</div>
                    </div>
                </div>
            </div>

            <!-- Right Panel: Results -->
            <div class="col-md-8">
                <div class="card h-100">
                    <div class="card-header text-primary">
                        <i class="fas fa-file-medical-alt"></i> Diagnosis Results
                    </div>
                    <div class="card-body" id="resultsContainer">
                        <div class="text-center text-muted mt-5">
                            <i class="fas fa-user-md fa-4x mb-3 opacity-50"></i>
                            <h4>Select symptoms and run diagnosis</h4>
                            <p>Results will appear here</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const searchInput = document.getElementById('searchInput');
            const checkboxes = document.querySelectorAll('.symptom-cb');
            const countDisplay = document.getElementById('countDisplay');
            
            // Search filter
            searchInput.addEventListener('input', function(e) {
                const term = e.target.value.toLowerCase();
                document.querySelectorAll('.symptom-item').forEach(item => {
                    const label = item.textContent.toLowerCase();
                    item.style.display = label.includes(term) ? 'block' : 'none';
                });
            });

            // Update count
            checkboxes.forEach(cb => {
                cb.addEventListener('change', () => {
                    const count = document.querySelectorAll('.symptom-cb:checked').length;
                    countDisplay.textContent = `${count} symptom${count !== 1 ? 's' : ''} selected`;
                });
            });

            // Clear all
            document.getElementById('clearBtn').addEventListener('click', () => {
                checkboxes.forEach(cb => cb.checked = false);
                countDisplay.textContent = '0 symptoms selected';
                document.getElementById('resultsContainer').innerHTML = `
                    <div class="text-center text-muted mt-5">
                        <i class="fas fa-user-md fa-4x mb-3 opacity-50"></i>
                        <h4>Select symptoms and run diagnosis</h4>
                        <p>Results will appear here</p>
                    </div>`;
            });

            // Diagnose
            document.getElementById('diagnoseBtn').addEventListener('click', async () => {
                const selected = Array.from(document.querySelectorAll('.symptom-cb:checked')).map(cb => cb.value);
                if (selected.length === 0) {
                    alert('Please select at least one symptom.');
                    return;
                }

                const resContainer = document.getElementById('resultsContainer');
                resContainer.innerHTML = '<div class="text-center mt-5"><div class="spinner-border text-primary" role="status"></div><p class="mt-2">Analyzing...</p></div>';

                try {
                    const response = await fetch('/api/diagnose', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' },
                        body: JSON.stringify({ symptoms: selected })
                    });
                    const data = await response.json();
                    
                    if (data.results.length === 0) {
                        resContainer.innerHTML = `
                            <div class="alert alert-warning bg-dark border-warning text-light">
                                <h5><i class="fas fa-exclamation-triangle text-warning"></i> No exact match found.</h5>
                                <p class="mb-0">Please try selecting more symptoms or consult a medical professional.</p>
                            </div>`;
                        return;
                    }

                    let html = `<h4 class="mb-4 border-bottom border-secondary pb-2">Analysis based on ${selected.length} symptom(s)</h4>`;
                    
                    data.results.forEach((r, idx) => {
                        html += `
                            <div class="mb-5 pb-3 border-bottom border-secondary">
                                <div class="d-flex justify-content-between align-items-center mb-2">
                                    <h3 class="text-info m-0">#${idx+1} ${r.disease}</h3>
                                    <span class="badge rounded-pill border severity-${r.severity}">Severity: ${r.severity.toUpperCase()}</span>
                                </div>
                                
                                <div class="mb-3">
                                    <div class="d-flex justify-content-between small text-muted mb-1">
                                        <span>Confidence Score</span>
                                        <span>${r.score}%</span>
                                    </div>
                                    <div class="progress">
                                        <div class="progress-bar" role="progressbar" style="width: ${r.score}%;" aria-valuenow="${r.score}" aria-valuemin="0" aria-valuemax="100"></div>
                                    </div>
                                </div>

                                <div class="row mt-4">
                                    <div class="col-md-5">
                                        <h6 class="text-success"><i class="fas fa-check-circle"></i> Matched Symptoms</h6>
                                        <ul class="text-light small">
                                            ${r.matched.map(s => `<li>${s}</li>`).join('')}
                                        </ul>
                                    </div>
                                    <div class="col-md-7">
                                        <h6 class="text-warning"><i class="fas fa-pills"></i> Recommended Actions</h6>
                                        <ul class="text-light small treatment-list">
                                            ${r.treatment.map(t => `<li>${t}</li>`).join('')}
                                        </ul>
                                    </div>
                                </div>

                                <div class="explanation-box mt-3 small text-light">
                                    <strong><i class="fas fa-lightbulb text-info"></i> Why this diagnosis?</strong><br>
                                    ${r.explanation}
                                </div>
                            </div>
                        `;
                    });
                    
                    html += `<div class="text-center text-muted small"><i class="fas fa-info-circle"></i> This system is for educational purposes only.</div>`;
                    resContainer.innerHTML = html;

                } catch (error) {
                    resContainer.innerHTML = `<div class="alert alert-danger">Error running diagnosis: ${error}</div>`;
                }
            });
        });
    </script>
</body>
</html>
"""

@app.route("/")
def index():
    symptoms = get_all_symptoms()
    return render_template_string(HTML_TEMPLATE, symptoms=symptoms)

@app.route("/api/diagnose", methods=["POST"])
def api_diagnose():
    data = request.json
    selected_symptoms = data.get("symptoms", [])
    
    reset_symptoms()
    for s in selected_symptoms:
        assert_symptom(s)
        
    results = run_diagnosis()
    return jsonify({"results": results})

def run_cli():
    print("\n" + "=" * 62)
    print("   DISEASE DIAGNOSIS EXPERT SYSTEM  (CLI)")
    print("=" * 62)

    all_syms = get_all_symptoms()
    print("\nKnown symptoms:")
    cols = 3
    rows = [all_syms[i::cols] for i in range(cols)]
    for row_items in zip(*rows):
        print("  " + "  |  ".join(f"{s.replace('_',' ').title():<28}" for s in row_items))

    print("\nEnter symptoms (comma-separated, use underscores e.g. fever, dry_cough):")
    raw = input(">> ").strip()
    if not raw:
        print("No input. Exiting.")
        return

    entered = [s.strip().lower().replace(" ", "_") for s in raw.split(",")]
    valid   = [s for s in entered if s in all_syms]

    reset_symptoms()
    for s in valid:
        assert_symptom(s)

    results = run_diagnosis()
    for i, r in enumerate(results, 1):
        print(f"\n#{i}  {r['disease']} (Confidence: {r['score']}%)")
        print(f"Explanation: {r['explanation']}")

if __name__ == "__main__":
    if "--cli" in sys.argv:
        run_cli()
    else:
        print("\nStarting Flask server. Open http://127.0.0.1:5000 in your browser to view the Expert System UI.")
        app.run(debug=True, use_reloader=False)
