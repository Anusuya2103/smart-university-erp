"""
University Management System - Flask Backend
Main application entry point
"""
from flask import Flask, jsonify
from flask_cors import CORS
from backend.config import FLASK_SECRET, FLASK_DEBUG, FLASK_PORT

# Import blueprints
from backend.routes.students import students_bp
from backend.routes.courses import courses_bp
from backend.routes.results import results_bp
from backend.routes.fees import fees_bp
from backend.routes.dashboard import dashboard_bp
from backend.routes.ai_routes import ai_bp
from backend.routes.counselling import counselling_bp
from backend.routes.transfers import transfers_bp
from backend.routes.hostel import hostel_bp
from backend.routes.library import library_bp
from backend.routes.placements import placements_bp
from backend.routes.grievances import grievances_bp
from backend.routes.events import events_bp
from backend.routes.academics import academics_bp
from backend.routes.hierarchy import hierarchy_bp
from backend.routes.auth import auth_bp
from backend.routes.transport import transport_bp
from backend.routes.medical import medical_bp
from backend.routes.principal import principal_bp

app = Flask(__name__)

# Configure CORS
CORS(app, resources={r"/api/*": {"origins": "*"}})

# Set secret key for sessions
app.secret_key = FLASK_SECRET

# Register blueprints with URL prefixes
app.register_blueprint(students_bp, url_prefix='/api/students')
app.register_blueprint(courses_bp, url_prefix='/api/courses')
app.register_blueprint(results_bp, url_prefix='/api/results')
app.register_blueprint(fees_bp, url_prefix='/api/fees')
app.register_blueprint(dashboard_bp, url_prefix='/api/dashboard')
app.register_blueprint(ai_bp, url_prefix='/api/ai')
app.register_blueprint(counselling_bp, url_prefix='/api/counselling')
app.register_blueprint(transfers_bp, url_prefix='/api/transfers')
app.register_blueprint(hostel_bp, url_prefix='/api/hostel')
app.register_blueprint(library_bp, url_prefix='/api/library')
app.register_blueprint(placements_bp, url_prefix='/api/placements')
app.register_blueprint(grievances_bp, url_prefix='/api/grievances')
app.register_blueprint(events_bp, url_prefix='/api/events')
app.register_blueprint(academics_bp, url_prefix='/api/academics')
app.register_blueprint(hierarchy_bp, url_prefix='/api/hierarchy')
app.register_blueprint(auth_bp, url_prefix='/api/auth')
app.register_blueprint(transport_bp, url_prefix='/api/transport')
app.register_blueprint(medical_bp, url_prefix='/api/medical')
app.register_blueprint(principal_bp, url_prefix='/api/principal')

# Root route
@app.route('/')
def index():
    """Root endpoint to check if API is running"""
    return jsonify({
        "message": "University Management System API is running",
        "status": "running",
        "version": "1.0.0"
    })

@app.route('/api/health')
def health_check():
    """Health check endpoint"""
    return jsonify({
        "status": "healthy",
        "database": "connected"
    })

# Error handlers
@app.errorhandler(404)
def not_found(error):
    return jsonify({"error": "Resource not found"}), 404

@app.errorhandler(500)
def internal_error(error):
    return jsonify({"error": "Internal server error"}), 500

if __name__ == '__main__':
    print(f"Starting University Management System API on port {FLASK_PORT}")
    app.run(
        host='0.0.0.0',
        port=FLASK_PORT,
        debug=FLASK_DEBUG
    )
