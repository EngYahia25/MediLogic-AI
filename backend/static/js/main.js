document.addEventListener('DOMContentLoaded', function() {
    // --- Theme Switcher Logic ---
    const toggleSwitch = document.querySelector('.theme-switch input[type="checkbox"]');
    const currentTheme = localStorage.getItem('theme');

    if (currentTheme) {
        document.documentElement.setAttribute('data-theme', currentTheme);
        if (currentTheme === 'light') {
            toggleSwitch.checked = true;
        }
    }

    function switchTheme(e) {
        if (e.target.checked) {
            document.documentElement.setAttribute('data-theme', 'light');
            localStorage.setItem('theme', 'light');
        } else {
            document.documentElement.setAttribute('data-theme', 'dark');
            localStorage.setItem('theme', 'dark');
        }
    }

    toggleSwitch.addEventListener('change', switchTheme, false);
    // ----------------------------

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
            
            let html = '';

            // Handle Triage Alerts
            if (data.alerts && data.alerts.length > 0) {
                html += `
                    <div class="alert alert-danger bg-danger text-light border-danger mb-4 shadow-lg">
                        <h4 class="alert-heading"><i class="fas fa-ambulance"></i> EMERGENCY TRIAGE ALERT</h4>
                        <ul class="mb-0">
                            ${data.alerts.map(a => `<li><strong>${a}</strong></li>`).join('')}
                        </ul>
                    </div>`;
            }

            if (!data.results || data.results.length === 0) {
                html += `
                    <div class="alert alert-warning bg-dark border-warning text-light">
                        <h5><i class="fas fa-exclamation-triangle text-warning"></i> No exact match found.</h5>
                        <p class="mb-0">Please try selecting more symptoms or consult a medical professional.</p>
                    </div>`;
                resContainer.innerHTML = html;
                return;
            }

            html += `<h4 class="mb-4 border-bottom border-secondary pb-2">Analysis based on ${selected.length} symptom(s)</h4>`;
            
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
                            <strong><i class="fas fa-brain text-info"></i> Explainable AI (XAI) Reasoning:</strong><br>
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
