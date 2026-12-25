from ai.chatbot import detect_intent


def test_detects_academic_intent():
    assert detect_intent('show my results and cgpa') == 'results'


def test_detects_fee_intent():
    assert detect_intent('which fees are overdue') == 'fees'


def test_unknown_intent_falls_back():
    assert detect_intent('tell me a joke') == 'unknown'


def test_chat_endpoint_rejects_missing_json():
    from ai.ai_service import app

    response = app.test_client().post('/api/ai/chat')
    assert response.status_code == 400
    assert 'JSON request body' in response.get_json()['error']
