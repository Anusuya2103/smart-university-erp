from ai.risk_predictor import predict_risk
import pytest


def test_high_risk_profile():
    result = predict_risk(attendance_pct=35, avg_marks=30, fail_count=3, overdue_fees=3, semester=4)
    assert result['risk_level'] in {'Medium', 'High'}
    assert result['risk_score'] >= 40
    assert len(result['factors']) >= 3


def test_low_risk_profile():
    result = predict_risk(attendance_pct=95, avg_marks=88, fail_count=0, overdue_fees=0, semester=6)
    assert result['risk_level'] == 'Low'
    assert result['at_risk'] is False


def test_invalid_attendance_is_rejected():
    with pytest.raises(ValueError, match='attendance_pct'):
        predict_risk(attendance_pct=101, avg_marks=80, fail_count=0, overdue_fees=0, semester=4)
