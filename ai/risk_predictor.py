"""
AI Risk Predictor - University Management System
Uses scikit-learn RandomForest to predict at-risk students
based on attendance, marks, fees, and academic history.
"""
import numpy as np
from sklearn.ensemble import RandomForestClassifier
from sklearn.preprocessing import StandardScaler
import joblib
import os

MODEL_PATH = os.path.join(os.path.dirname(__file__), 'models', 'risk_model.pkl')
SCALER_PATH = os.path.join(os.path.dirname(__file__), 'models', 'scaler.pkl')

# Feature names used for training and prediction
FEATURES = ['attendance_pct', 'avg_marks', 'fail_count', 'overdue_fees', 'semester']

def _get_training_data():
    """
    Synthetic training data based on real student patterns.
    In production, this would be pulled from historical Oracle data.
    Each row: [attendance_pct, avg_marks, fail_count, overdue_fees, semester]
    Label: 1 = at_risk, 0 = not_at_risk
    """
    X = np.array([
        # Not at risk - good students
        [95, 88, 0, 0, 4], [100, 92, 0, 0, 4], [90, 85, 0, 0, 6],
        [85, 78, 0, 0, 4], [92, 91, 0, 0, 6], [88, 82, 0, 0, 2],
        [95, 75, 0, 0, 4], [80, 70, 0, 0, 4], [90, 80, 0, 1, 4],
        [85, 73, 0, 0, 6], [92, 88, 0, 0, 2], [78, 72, 0, 0, 4],
        [88, 79, 0, 0, 6], [95, 93, 0, 0, 4], [82, 76, 0, 0, 2],
        # Borderline
        [75, 55, 0, 1, 4], [70, 52, 0, 0, 4], [76, 58, 1, 1, 4],
        [72, 50, 0, 2, 6], [78, 48, 0, 1, 2], [74, 53, 1, 0, 4],
        # At risk - poor attendance
        [40, 45, 1, 2, 4], [30, 38, 2, 1, 4], [20, 35, 1, 3, 4],
        [50, 42, 1, 2, 6], [45, 40, 2, 1, 4], [35, 30, 2, 2, 4],
        # At risk - poor marks
        [80, 32, 2, 1, 4], [75, 28, 3, 0, 4], [85, 35, 2, 2, 6],
        [70, 30, 2, 1, 4], [65, 25, 3, 2, 4], [72, 38, 1, 3, 4],
        # At risk - both poor
        [25, 28, 3, 3, 4], [30, 32, 2, 2, 4], [20, 25, 3, 2, 6],
        [40, 35, 2, 3, 4], [35, 30, 3, 1, 4], [45, 38, 2, 2, 4],
    ])
    y = np.array([
        0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,  # not at risk
        1,1,1,1,1,1,                      # borderline -> at risk
        1,1,1,1,1,1,                      # poor attendance
        1,1,1,1,1,1,                      # poor marks
        1,1,1,1,1,1,                      # both poor
    ])
    return X, y

def train_model():
    """Train and save the risk prediction model."""
    os.makedirs(os.path.dirname(MODEL_PATH), exist_ok=True)
    X, y = _get_training_data()
    scaler = StandardScaler()
    X_scaled = scaler.fit_transform(X)
    model = RandomForestClassifier(n_estimators=100, random_state=42, max_depth=5)
    model.fit(X_scaled, y)
    joblib.dump(model, MODEL_PATH)
    joblib.dump(scaler, SCALER_PATH)
    return model, scaler

def _load_model():
    """Load model from disk, train if not exists."""
    if not os.path.exists(MODEL_PATH):
        return train_model()
    return joblib.load(MODEL_PATH), joblib.load(SCALER_PATH)

def _validate_feature(name, value, minimum, maximum):
    """Validate and normalize a numeric model input."""
    if value is None:
        return minimum
    try:
        number = float(value)
    except (TypeError, ValueError) as exc:
        raise ValueError(f"{name} must be numeric") from exc
    if not np.isfinite(number):
        raise ValueError(f"{name} must be finite")
    if number < minimum or number > maximum:
        raise ValueError(f"{name} must be between {minimum} and {maximum}")
    return number

def predict_risk(attendance_pct, avg_marks, fail_count, overdue_fees, semester):
    """
    Predict risk level for a student.
    Returns dict with risk_level, risk_score, confidence, factors.
    """
    model, scaler = _load_model()
    attendance_pct = _validate_feature('attendance_pct', attendance_pct, 0, 100)
    avg_marks = _validate_feature('avg_marks', avg_marks, 0, 100)
    fail_count = _validate_feature('fail_count', fail_count, 0, 20)
    overdue_fees = _validate_feature('overdue_fees', overdue_fees, 0, 100)
    semester = _validate_feature('semester', semester, 1, 12)

    features = np.array([[
        attendance_pct,
        avg_marks,
        fail_count,
        overdue_fees,
        semester
    ]])
    features_scaled = scaler.transform(features)
    prediction = model.predict(features_scaled)[0]
    proba = model.predict_proba(features_scaled)[0]
    confidence = float(proba[1]) if prediction == 1 else float(proba[0])
    risk_score = round(float(proba[1]) * 100, 1)

    # Determine risk level
    if risk_score >= 70:
        risk_level = 'High'
    elif risk_score >= 40:
        risk_level = 'Medium'
    else:
        risk_level = 'Low'

    # Build human-readable factors
    factors = []
    if (attendance_pct or 0) < 75:
        factors.append(f"Low attendance ({attendance_pct or 0}%)")
    if (avg_marks or 0) < 50:
        factors.append(f"Low average marks ({avg_marks or 0}%)")
    if (fail_count or 0) > 0:
        factors.append(f"{fail_count} failed subject(s)")
    if (overdue_fees or 0) > 0:
        factors.append(f"{overdue_fees} overdue fee(s)")
    if not factors:
        factors.append("Good academic standing")

    # Feature importances
    importances = model.feature_importances_
    feature_importance = {
        FEATURES[i]: round(float(importances[i]) * 100, 1)
        for i in range(len(FEATURES))
    }

    return {
        'at_risk': bool(prediction),
        'risk_level': risk_level,
        'risk_score': risk_score,
        'confidence': round(confidence * 100, 1),
        'factors': factors,
        'feature_importance': feature_importance
    }

def predict_risk_for_student(student_data: dict) -> dict:
    """Wrapper that accepts a student dict from the database."""
    return predict_risk(
        attendance_pct=student_data.get('attendance_pct') or 0,
        avg_marks=student_data.get('avg_marks') or 0,
        fail_count=student_data.get('fail_count') or 0,
        overdue_fees=student_data.get('overdue_fees') or 0,
        semester=student_data.get('semester') or 4
    )
