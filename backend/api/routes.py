from flask import Blueprint, jsonify, request, render_template
from backend.services.prolog_service import prolog_service
from backend.models.database import db, DiagnosisSession, Patient, User

api_bp = Blueprint('api', __name__)
web_bp = Blueprint('web', __name__)

@web_bp.route("/")
def index():
    symptoms = prolog_service.get_all_symptoms()
    return render_template("index.html", symptoms=symptoms)

@api_bp.route("/diagnose", methods=["POST"])
def api_diagnose():
    data = request.json
    selected_symptoms = data.get("symptoms", [])
    patient_id = data.get("patient_id") # Optional for now
    
    prolog_service.reset_symptoms()
    for s in selected_symptoms:
        prolog_service.assert_symptom(s)
        
    diagnosis = prolog_service.run_diagnosis()

    # Persistence Logic
    if patient_id:
        session = DiagnosisSession(
            patient_id=patient_id,
            symptoms=",".join(selected_symptoms),
            results=diagnosis['results'],
            alerts=diagnosis['alerts']
        )
        db.session.add(session)
        db.session.commit()
        diagnosis['session_id'] = session.id

    return jsonify(diagnosis)
