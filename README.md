# 🩺 MediLogic AI — Advanced Explainable Medical Expert System

[![Python 3.11](https://img.shields.io/badge/Python-3.11-blue.svg?logo=python&logoColor=white)](https://www.python.org/)
[![Prolog](https://img.shields.io/badge/Logic-SWI--Prolog-red.svg?logo=prolog&logoColor=white)](https://www.swi-prolog.org/)
[![Flask](https://img.shields.io/badge/Framework-Flask-black.svg?logo=flask&logoColor=white)](https://flask.palletsprojects.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
[![Docker](https://img.shields.io/badge/Deployment-Docker-blue.svg?logo=docker&logoColor=white)](https://www.docker.com/)

> **MediLogic AI** is a production-grade, thesis-level Expert System that bridges Symbolic AI (Logic Programming) with modern Web Architecture. It demonstrates advanced Knowledge Representation, Rule-Based Reasoning, and Explainable AI (XAI) to assist in medical diagnostic reasoning.

---

## 🌟 Key Features

- **🧠 Advanced Inference Engine**: Implements Certainty Factors (MYCIN-style) and fuzzy thresholding for probabilistic reasoning under uncertainty.
- **🔍 Explainable AI (XAI)**: Generates human-readable reasoning traces, explaining *why* a diagnosis was reached and what evidence supports it.
- **🚑 Emergency Triage**: Automatic "Red Flag" detection for life-threatening symptoms (e.g., chest pain, respiratory distress).
- **🎨 Glassmorphism UI**: Premium, modern dashboard with dynamic Light/Dark modes and animated confidence gauges.
- **🗄️ Clinical Persistence**: Built-in SQLAlchemy database to track patient history and longitudinal diagnosis sessions.
- **🐳 Production Ready**: Fully containerized with Docker and automated CI/CD via GitHub Actions.

---

## 🏗️ System Architecture

MediLogic AI follows a **Modular Clean Architecture**, separating the symbolic reasoning layer from the presentation and service layers.

```mermaid
graph TD
    User((User)) --> WebUI[Glassmorphism Frontend]
    WebUI --> Flask[Flask API Layer]
    Flask --> DB[(SQLite / PostgreSQL)]
    Flask --> Service[Diagnosis Service]
    Service --> Bridge[PySwip Bridge]
    Bridge --> KB[Prolog Knowledge Base]
    KB --> Rules[Certainty Factor Rules]
    Rules --> XAI[Explanation Engine]
    XAI --> Output[Diagnosis + Rationale]
    Output --> Flask
```

---

## 🧬 AI & Reasoning Methodology

Unlike simple decision trees, MediLogic AI uses **Certainty Factor Aggregation** to handle the inherent uncertainty of medical diagnosis.

### 1. Certainty Factor (CF) Rules
Each symptom-disease relationship is assigned a weight (CF) from $0.0$ to $1.0$.
```prolog
symptom_weight(flu, fever, 0.7).
symptom_weight(flu, body_ache, 0.8).
```

### 2. Probabilistic Aggregation
When multiple symptoms match, their CFs are aggregated using the MYCIN formula:
$$CF_{combine}(CF_1, CF_2) = CF_1 + CF_2 - (CF_1 \times CF_2)$$
This ensures that as more evidence accumulates, the confidence score asymptotically approaches 100%.

---

## 🛠️ Technology Stack

- **Reasoning**: [SWI-Prolog](https://www.swi-prolog.org/)
- **Backend**: Python 3.11, [Flask](https://flask.palletsprojects.com/)
- **Database**: [SQLAlchemy](https://www.sqlalchemy.org/) (SQLite for portability)
- **Frontend**: Bootstrap 5, Inter Font, Glassmorphism CSS
- **Bridge**: [PySwip](https://github.com/yuce/pyswip)
- **Deployment**: Docker, Docker Compose

---

## 🚀 Getting Started

### Prerequisites
- [Python 3.11+](https://www.python.org/downloads/)
- [SWI-Prolog](https://www.swi-prolog.org/download/stable) (Required for the logic engine)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/EngYahia25/MediLogic-AI.git
   cd MediLogic-AI
   ```

2. **Set up virtual environment**
   ```bash
   python -m venv venv
   source venv/bin/activate  # Windows: venv\Scripts\activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Run the application**
   ```bash
   python backend/app.py
   ```
   Visit `http://127.0.0.1:5000` in your browser.

---

## 🐳 Docker Deployment

For a production-grade setup without manual Prolog installation:

```bash
docker-compose up --build
```
This will build the environment, install SWI-Prolog inside the container, and launch the service.

---

## 📂 Project Structure

```text
MediLogic-AI/
├── backend/
│   ├── api/             # Flask Blueprints & Routes
│   ├── models/          # SQLAlchemy Database Models
│   ├── services/        # Prolog Bridge & Business Logic
│   ├── static/          # CSS, JS, and Assets
│   ├── templates/       # HTML Templates
│   └── app.py           # Application Entry Point
├── prolog/
│   ├── knowledge_base.pl # Diseases, Symptoms & Weights
│   ├── rules.pl         # CF Aggregation Logic
│   └── inference.pl     # Diagnosis & XAI Engine
├── tests/               # Unit & Integration Tests
├── Dockerfile           # Container Configuration
└── docker-compose.yml   # Multi-service Orchestration
```

---

## 🎓 Academic Context

This project was developed as part of a **University Graduation Thesis** focusing on the intersection of Symbolic AI and Modern Software Engineering.

**Key Research Contributions:**
- Implementation of non-boolean reasoning in clinical expert systems.
- Design of a transparent, contrastive Explanation Engine for Symbolic Logic.
- Bridging high-level logic programming with RESTful microservices.

---

## 📄 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

## 👥 Authors

- **EngYahia25** - *Initial Work & Architecture* - [GitHub](https://github.com/EngYahia25)

---

<p align="center">
  Built with ❤️ for AI Research and Medical Informatics.
</p>
