import os
from pyswip import Prolog

class PrologService:
    def __init__(self):
        self.prolog = Prolog()
        self.prolog_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', 'prolog'))
        self._load_knowledge_base()

    def _load_knowledge_base(self):
        # We must consult them in a logical order so rules and facts are loaded together
        self.prolog.consult(os.path.join(self.prolog_dir, "knowledge_base.pl").replace('\\', '/'))
        self.prolog.consult(os.path.join(self.prolog_dir, "rules.pl").replace('\\', '/'))
        self.prolog.consult(os.path.join(self.prolog_dir, "inference.pl").replace('\\', '/'))

    @staticmethod
    def _atom(val):
        return str(val)

    @staticmethod
    def _list_atoms(val):
        if isinstance(val, list):
            return [str(v) for v in val]
        return [str(val)]

    def reset_symptoms(self):
        list(self.prolog.query("retractall(symptom(_))"))

    def assert_symptom(self, sym):
        list(self.prolog.query(f"assertz(symptom({sym}))"))

    def get_all_symptoms(self):
        syms = []
        for sol in self.prolog.query("all_known_symptoms(S)"):
            syms = [self._atom(s) for s in sol["S"]]
            break
        return sorted(syms)

    def run_diagnosis(self):
        # Step 1: Evaluate Red Flag Triages
        alerts = []
        for sol in self.prolog.query("check_triage(Alerts)"):
            alerts = self._list_atoms(sol["Alerts"])
            break

        # Step 2: find every disease that matches current symptoms
        matched_map = {}
        for sol in self.prolog.query("all_diseases(All), member(D, All), disease_match(D, Matched)"):
            d = self._atom(sol["D"])
            m = self._list_atoms(sol["Matched"])
            matched_map[d] = m

        if not matched_map:
            return {"alerts": alerts, "results": []}

        results = []
        for disease, matched in matched_map.items():
            score = 0
            for sol in self.prolog.query(f"confidence({disease}, Score)"):
                score = int(sol["Score"])
                break

            explanation = "No explanation available."
            # We need to pass the matched list to generate_xai. 
            # Easiest way is to construct a prolog list string:
            matched_str = "[" + ",".join([m for m in matched]) + "]"
            for sol in self.prolog.query(f"explanation({disease}, BaseExpl), generate_xai({disease}, {matched_str}, BaseExpl, Expl)"):
                explanation = self._atom(sol["Expl"])
                break

            treatment = []
            for sol in self.prolog.query(f"treatment({disease}, T)"):
                treatment = self._list_atoms(sol["T"])
                break

            severity = "unknown"
            for sol in self.prolog.query(f"severity({disease}, Sev)"):
                severity = self._atom(sol["Sev"])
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
        return {"alerts": alerts, "results": results}

# Singleton instance
prolog_service = PrologService()
