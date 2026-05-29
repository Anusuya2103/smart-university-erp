"""
AI Chatbot - University Management System
Rule-based NLP chatbot that queries the Oracle database
to answer student/faculty questions in natural language.
"""
import re
from backend.db import execute_query

# Intent patterns
INTENTS = [
    ('results',     r'result|mark|grade|score|exam|performance|cgpa|gpa'),
    ('fees',        r'fee|payment|due|pending|paid|overdue|amount|pay'),
    ('attendance',  r'attendance|present|absent|class|missed'),
    ('courses',     r'course|subject|enrolled|class|credit'),
    ('timetable',   r'timetable|schedule|time|when|class|room'),
    ('toppers',     r'topper|rank|best|highest|first'),
    ('at_risk',     r'at.?risk|danger|fail|struggling|weak'),
    ('profile',     r'profile|info|detail|department|semester|roll'),
    ('help',        r'help|what can|how|hi|hello|hey'),
]

def detect_intent(message: str) -> str:
    msg = message.lower()
    for intent, pattern in INTENTS:
        if re.search(pattern, msg):
            return intent
    return 'unknown'

def get_student_context(student_id: int) -> dict:
    """Fetch student summary from DB for context."""
    try:
        rows = execute_query("""
            SELECT s.first_name||' '||s.last_name AS name, s.roll_no,
                   d.dept_name, s.semester,
                   (SELECT ROUND(AVG(er.marks_obtained),1) FROM exam_results er
                    WHERE er.student_id=s.student_id AND er.exam_type='final') avg_marks,
                   (SELECT COUNT(*) FROM exam_results er
                    WHERE er.student_id=s.student_id AND er.grade='F') fails,
                   (SELECT ROUND(SUM(CASE WHEN a.is_present=1 THEN 1 ELSE 0 END)*100.0/NULLIF(COUNT(*),0),1)
                    FROM attendance a WHERE a.student_id=s.student_id) att_pct,
                   (SELECT COUNT(*) FROM fees f
                    WHERE f.student_id=s.student_id AND f.status IN ('pending','overdue')
                    AND f.due_date < SYSDATE) overdue_fees
            FROM students s JOIN departments d ON s.dept_id=d.dept_id
            WHERE s.student_id=:sid
        """, {"sid": student_id})
        return rows[0] if rows else {}
    except Exception:
        return {}

def handle_results(student_id: int, ctx: dict) -> str:
    try:
        rows = execute_query("""
            SELECT c.course_code, c.course_name, er.exam_type,
                   er.marks_obtained, er.max_marks, er.grade
            FROM exam_results er JOIN courses c ON er.course_id=c.course_id
            WHERE er.student_id=:sid ORDER BY er.exam_type, c.course_code
        """, {"sid": student_id})
        if not rows:
            return "I couldn't find any exam results for you yet."
        lines = [f"📝 **Your Exam Results:**\n"]
        for r in rows:
            pct = round(r['marks_obtained'] / r['max_marks'] * 100, 1)
            lines.append(f"• {r['course_code']} ({r['exam_type']}): {r['marks_obtained']}/{r['max_marks']} — Grade **{r['grade']}** ({pct}%)")
        avg = ctx.get('avg_marks')
        if avg:
            lines.append(f"\n📊 Your overall average: **{avg}%**")
        return "\n".join(lines)
    except Exception as e:
        return f"Sorry, I couldn't fetch your results. ({e})"

def handle_fees(student_id: int) -> str:
    try:
        rows = execute_query("""
            SELECT fee_type, amount, due_date, paid_date, status, academic_year
            FROM fees WHERE student_id=:sid ORDER BY due_date DESC
        """, {"sid": student_id})
        if not rows:
            return "No fee records found for your account."
        lines = ["💰 **Your Fee Summary:**\n"]
        total_due = 0
        for f in rows:
            icon = "✅" if f['status'] == 'paid' else "⚠️"
            lines.append(f"{icon} {f['fee_type']}: ₹{f['amount']:,.0f} — **{f['status'].upper()}**")
            if f['status'] != 'paid':
                total_due += f['amount']
        if total_due > 0:
            lines.append(f"\n🔴 Total outstanding: **₹{total_due:,.0f}**")
        else:
            lines.append("\n✅ All fees are cleared!")
        return "\n".join(lines)
    except Exception as e:
        return f"Sorry, I couldn't fetch your fee details. ({e})"

def handle_attendance(student_id: int, ctx: dict) -> str:
    try:
        rows = execute_query("""
            SELECT c.course_code, c.course_name,
                   SUM(CASE WHEN a.is_present=1 THEN 1 ELSE 0 END) present,
                   COUNT(*) total
            FROM attendance a JOIN courses c ON a.course_id=c.course_id
            WHERE a.student_id=:sid GROUP BY c.course_code, c.course_name
            ORDER BY c.course_code
        """, {"sid": student_id})
        if not rows:
            return "No attendance records found yet."
        lines = ["📅 **Your Attendance:**\n"]
        for r in rows:
            pct = round(r['present'] / r['total'] * 100, 1) if r['total'] > 0 else 0
            icon = "✅" if pct >= 75 else "⚠️"
            lines.append(f"{icon} {r['course_code']} - {r['course_name']}: {r['present']}/{r['total']} classes ({pct}%)")
        overall = ctx.get('att_pct')
        if overall:
            lines.append(f"\n📊 Overall attendance: **{overall}%**")
            if overall < 75:
                lines.append("⚠️ Warning: Your attendance is below 75%. Please attend more classes!")
        return "\n".join(lines)
    except Exception as e:
        return f"Sorry, I couldn't fetch your attendance. ({e})"

def handle_courses(student_id: int) -> str:
    try:
        rows = execute_query("""
            SELECT c.course_code, c.course_name, c.credits, c.semester,
                   f.first_name||' '||f.last_name AS faculty_name
            FROM enrollments e
            JOIN courses c ON e.course_id=c.course_id
            JOIN faculty f ON e.faculty_id=f.faculty_id
            WHERE e.student_id=:sid ORDER BY c.semester, c.course_code
        """, {"sid": student_id})
        if not rows:
            return "You are not enrolled in any courses yet."
        lines = ["📚 **Your Enrolled Courses:**\n"]
        for r in rows:
            lines.append(f"• **{r['course_code']}** — {r['course_name']} ({r['credits']} credits, Sem {r['semester']})\n  Faculty: {r['faculty_name']}")
        return "\n".join(lines)
    except Exception as e:
        return f"Sorry, I couldn't fetch your courses. ({e})"

def handle_timetable(student_id: int) -> str:
    try:
        rows = execute_query("""
            SELECT t.day_of_week, c.course_code, c.course_name, t.room_no, t.start_time, t.end_time
            FROM timetable t JOIN courses c ON t.course_id=c.course_id
            JOIN enrollments e ON e.course_id=t.course_id AND e.student_id=:sid
            ORDER BY DECODE(t.day_of_week,'Monday',1,'Tuesday',2,'Wednesday',3,'Thursday',4,'Friday',5,6), t.start_time
        """, {"sid": student_id})
        if not rows:
            return "No timetable found for your enrolled courses."
        lines = ["🗓️ **Your Timetable:**\n"]
        current_day = None
        for r in rows:
            if r['day_of_week'] != current_day:
                current_day = r['day_of_week']
                lines.append(f"\n**{current_day}**")
            lines.append(f"  • {r['start_time']}–{r['end_time']} | {r['course_code']} — {r['course_name']} | Room: {r['room_no']}")
        return "\n".join(lines)
    except Exception as e:
        return f"Sorry, I couldn't fetch your timetable. ({e})"

def handle_profile(student_id: int, ctx: dict) -> str:
    if not ctx:
        return "I couldn't find your profile information."
    return (
        f"👤 **Your Profile:**\n\n"
        f"• Name: **{ctx.get('name', '-')}**\n"
        f"• Roll No: {ctx.get('roll_no', '-')}\n"
        f"• Department: {ctx.get('dept_name', '-')}\n"
        f"• Semester: {ctx.get('semester', '-')}\n"
        f"• Average Marks: {ctx.get('avg_marks') or 'N/A'}%\n"
        f"• Attendance: {ctx.get('att_pct') or 'N/A'}%\n"
        f"• Overdue Fees: {ctx.get('overdue_fees', 0)}"
    )

def handle_help() -> str:
    return (
        "👋 **Hi! I'm your University AI Assistant.**\n\n"
        "I can help you with:\n"
        "• 📝 **Results** — 'Show my results' or 'What are my grades?'\n"
        "• 💰 **Fees** — 'What fees are pending?' or 'Show my fee status'\n"
        "• 📅 **Attendance** — 'What is my attendance?'\n"
        "• 📚 **Courses** — 'What courses am I enrolled in?'\n"
        "• 🗓️ **Timetable** — 'Show my timetable'\n"
        "• 👤 **Profile** — 'Show my profile'\n\n"
        "Just ask me anything!"
    )

def get_chatbot_response(message: str, student_id: int) -> str:
    """Main entry point — detect intent and return response."""
    intent = detect_intent(message)
    ctx = get_student_context(student_id)

    if intent == 'results':
        return handle_results(student_id, ctx)
    elif intent == 'fees':
        return handle_fees(student_id)
    elif intent == 'attendance':
        return handle_attendance(student_id, ctx)
    elif intent == 'courses':
        return handle_courses(student_id)
    elif intent == 'timetable':
        return handle_timetable(student_id)
    elif intent == 'profile':
        return handle_profile(student_id, ctx)
    elif intent == 'help':
        return handle_help()
    else:
        return (
            "🤔 I'm not sure I understood that. Try asking about:\n"
            "results, fees, attendance, courses, timetable, or your profile.\n"
            "Type **help** to see all options."
        )
