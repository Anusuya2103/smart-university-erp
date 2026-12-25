from ai.chatbot import detect_intent


def test_detects_academic_intent():
    assert detect_intent('show my results and cgpa') == 'results'


def test_detects_fee_intent():
    assert detect_intent('which fees are overdue') == 'fees'


def test_unknown_intent_falls_back():
    assert detect_intent('tell me a joke') == 'unknown'
