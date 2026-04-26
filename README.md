<div align="center">
  
# 🩺 MediLogic AI
**AI-Powered Medical Expert System Using Prolog & Python**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![Python](https://img.shields.io/badge/Python-3.8%2B-green.svg)](https://www.python.org/)
[![Prolog](https://img.shields.io/badge/SWI--Prolog-10.0%2B-red.svg)](https://www.swi-prolog.org/)
[![Flask](https://img.shields.io/badge/Flask-Web%20App-black.svg)](https://flask.palletsprojects.com/)

</div>

---

## 📋 Project Description
**MediLogic AI** is a professional, production-quality medical expert system that diagnoses diseases based on patient symptoms. It utilizes **SWI-Prolog** as an inference engine for logical rule-based reasoning, seamlessly integrated with a modern **Flask (Python)** web interface.

This project was built to demonstrate core Artificial Intelligence concepts, specifically Knowledge Representation and Rule-Based Reasoning, making it ideal for academic submission or portfolio showcasing.

---

## ✨ Features
*   **🧠 Rule-Based Reasoning**: Accurately infers over 15 common diseases using a highly structured Prolog knowledge base.
*   **⚙️ Advanced Inference Engine**: Uses Prolog's backward-chaining logic coupled with partial-match confidence scoring to handle complex, ambiguous symptom sets.
*   **💻 Modern Web Interface**: A responsive, dark-themed Flask frontend built with Bootstrap, replacing traditional CLI/Tkinter limitations.
*   **💡 Explanation System**: Provides a transparent "Why this diagnosis?" reasoning for every inferred disease.
*   **💊 Treatment Recommendations**: Suggests immediate medical actions and basic treatments based on severity.
*   **🐍 Python-Prolog Bridge**: Flawless integration between Python and Prolog using `pyswip`.

---

## 🏗️ System Architecture

The project follows a clean, modular architecture separating the interface logic from the inference engine.

```mermaid
graph TD;
    User((User)) --> |Selects Symptoms| Frontend[HTML/JS Web Interface]
    Frontend --> |POST /api/diagnose| Backend[Python Flask Server]
    Backend --> |Asserts Facts| Bridge[pyswip Bridge]
    Bridge --> |Queries Rules| Prolog[(Prolog Knowledge Base)]
    Prolog --> |Inference Results| Bridge
    Bridge --> |JSON Response| Backend
    Backend --> |Dynamic UI Update| Frontend
```

### Knowledge Base Structure
The Prolog logic is split into three main components:
1.  `knowledge_base.pl`: Contains dynamic facts, disease-to-symptom mappings, severity levels, and explanations.
2.  `rules.pl`: Contains helper logic (e.g., `find_matched/2`, `confidence/2`) for rule evaluation.
3.  `inference.pl`: Houses the primary `diagnose/1` predicate to aggregate and sort results by confidence.

---

## 🛠️ Technologies Used
*   **SWI-Prolog**: Core logic, facts, and backward-chaining inference.
*   **Python 3**: Application controller and logic bridge.
*   **Flask**: REST API and Web Server.
*   **pyswip**: The bridge module connecting Python and SWI-Prolog.
*   **HTML/CSS/JS (Bootstrap 5)**: Frontend UI design.

---

## 🚀 Installation & Usage

### Prerequisites
1.  **Python 3.8+** installed.
2.  **SWI-Prolog** installed and added to your system `PATH`. [Download here](https://www.swi-prolog.org/Download.html).

### Setup Instructions
1. **Clone the repository:**
   ```bash
   git clone https://github.com/EngYahia25/MediLogic-AI.git
   cd MediLogic-AI
   ```

2. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

3. **Run the Web Interface:**
   ```bash
   python main.py
   ```
   *Open `http://127.0.0.1:5000` in your web browser.*

4. **(Optional) Run in CLI Mode:**
   ```bash
   python main.py --cli
   ```

---

## 🔍 Example Interaction

**User Input (Symptoms):**
`Fever`, `Dry Cough`, `Fatigue`, `Loss of Taste`

**System Inference Pipeline:**
1. Python asserts symptoms as facts into Prolog (`assertz(symptom(fever))`).
2. Prolog evaluates `disease(D, Matched)` to find constraints matching the active facts.
3. Prolog calculates the `confidence/2` based on matched vs total required symptoms.

**Output Diagnosis:**
*   **Disease:** COVID-19
*   **Severity:** HIGH
*   **Confidence Score:** 63%
*   **Explanation:** "COVID-19 is caused by SARS-CoV-2. Loss of taste/smell combined with fever and dry cough are hallmark symptoms..."
*   **Recommended Actions:** Isolate immediately, Monitor oxygen levels, Rest, Seek medical attention if breathing worsens.

---

## 🔮 Future Improvements
*   **Database Integration**: Store patient diagnostic history using PostgreSQL or MongoDB.
*   **Fuzzy Logic**: Implement fuzzy logic in Prolog to handle the severity of individual symptoms (e.g., "mild fever" vs "high fever").
*   **Authentication**: Add user login for distinct Doctor / Patient views.
*   **Expanded Knowledge Base**: Include hundreds of diseases with integration into standardized medical APIs.

---
<div align="center">
  <i>Developed for AI 406 – Knowledge Representation and Reasoning</i>
</div>
