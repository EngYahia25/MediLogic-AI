import os
import sys

# Ensure backend package can be imported
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))

from flask import Flask
from backend.api.routes import api_bp, web_bp
from backend.models.database import db

def create_app():
    app = Flask(__name__, template_folder="templates", static_folder="static")
    
    # Database Configuration
    app.config['SQLALCHEMY_DATABASE_URI'] = 'sqlite:///medilogic.db'
    app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
    
    db.init_app(app)
    
    with app.app_context():
        db.create_all()
    
    app.register_blueprint(web_bp)
    app.register_blueprint(api_bp, url_prefix="/api")
    
    return app

if __name__ == "__main__":
    app = create_app()
    print("\nStarting Flask server. Open http://127.0.0.1:5000 in your browser to view the Expert System UI.")
    app.run(debug=True, use_reloader=False)
