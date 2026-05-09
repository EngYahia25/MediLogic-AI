# Changelog

All notable changes to this project will be documented in this file.

## [2.0.0] - 2026-05-10

### Added
- **Advanced AI Reasoning**: Implemented Certainty Factors (MYCIN-style) and fuzzy-inspired thresholding for nuanced diagnosis.
- **Explainable AI (XAI)**: New Prolog-driven explanation engine providing detailed reasoning traces for every diagnosis.
- **Modern UI/UX**: Completely redesigned frontend with Glassmorphism, Light/Dark modes, and animated confidence gauges.
- **Database Integration**: Added SQLAlchemy persistence for users, patients, and diagnosis sessions.
- **Containerization**: Docker and Docker Compose support for production-ready deployment.
- **CI/CD**: GitHub Actions workflow for automated testing and environment validation.

### Changed
- **Architectural Refactor**: Moved from monolithic `main.py` to a modular Clean Architecture with dedicated service and API layers.
- **Knowledge Base Redesign**: Formalized ontology with symptom weights, categories, and emergency triage "red flags".

### Removed
- Legacy monolithic `main.py` and inline HTML templates.
- Simplistic boolean symptom matching.
