"""
Configuration for University Management System
Loads environment variables from .env file
"""
import os
from dotenv import load_dotenv

# Load environment variables from .env file
load_dotenv()

# Oracle Database Configuration
ORACLE_USER = os.getenv('ORACLE_USER', 'uni_admin')
ORACLE_PASS = os.getenv('ORACLE_PASS', 'your_password_here')
ORACLE_DSN = os.getenv('ORACLE_DSN', 'localhost:1521/XEPDB1')

# Flask Configuration
FLASK_SECRET = os.getenv('FLASK_SECRET', 'change_this_secret_key')
FLASK_DEBUG = os.getenv('FLASK_DEBUG', 'True').lower() == 'true'
FLASK_PORT = int(os.getenv('FLASK_PORT', 5000))

# Database connection pool settings
DB_MIN_CONNECTIONS = 2
DB_MAX_CONNECTIONS = 10
