from flask import Blueprint, render_template, session, redirect, url_for, request, flash
from db import mysql
from functools import wraps
from flask import  jsonify
from MySQLdb.cursors import DictCursor
import random


# ----------------------------- Blueprint -----------------------------
student_bp = Blueprint(
    'student',
    __name__,
    url_prefix='/student',
    template_folder='../templates/student'
)

# ----------------------------- Decorator -----------------------------
def student_login_required(f):
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if session.get('role') != 'student':
            return redirect(url_for('auth.login'))
        return f(*args, **kwargs)
    return decorated_function

@student_bp.route('/lectures')
def lectures():
    cursor = mysql.connection.cursor()

    cursor.execute("SELECT * FROM lectures")
    lectures = cursor.fetchall()

    cursor.close()

    return render_template('student/lectures.html', lectures=lectures)

# ----------------------------- Dashboard -----------------------------
@student_bp.route('/dashboard')
@student_login_required
def dashboard():
    print("STUDENT DASHBOARD: SESSION ROLE =", session.get('role'))
    # Explicit template path
    return render_template('student/dashboard.html')


# ----------------------------- Question Banks -----------------------------
@student_bp.route('/question_banks', endpoint='question_banks')
def question_banks():
    cur = mysql.connection.cursor()

    # Get all exams
    cur.execute("SELECT DISTINCT exam FROM question_bank")
    exams = [row['exam'] for row in cur.fetchall()]

    # Get subjects and PDF files per exam
    subject_pdfs = {}
    for exam in exams:
        cur.execute("SELECT subject, pdf_file FROM question_bank WHERE exam=%s", (exam,))
        subjects = [{"name": row['subject'], "pdf": row['pdf_file']} for row in cur.fetchall()]
        subject_pdfs[exam] = subjects

    cur.close()

    return render_template(
        'student/question_banks.html',
        exams=exams,
        subject_pdfs=subject_pdfs,
        show_subjects=False
    )

@student_bp.route('/question_banks/<exam>')
@student_login_required
def exam_subjects(exam):
    cur = mysql.connection.cursor()

    # Fetch distinct subjects for this exam
    cur.execute("SELECT DISTINCT subject FROM question_bank WHERE exam=%s", (exam,))
    subjects = [row['subject'] for row in cur.fetchall()]

    # Fetch all PDFs per subject
    subject_pdfs = {}
    for subject in subjects:
        cur.execute(
            "SELECT pdf_file FROM question_bank WHERE exam=%s AND subject=%s",
            (exam, subject)
        )
        subject_pdfs[subject] = [row['pdf_file'] for row in cur.fetchall()]

    cur.close()

    return render_template(
        'student/question_banks.html',
        exam=exam,
        subjects=subjects,
        subject_pdfs=subject_pdfs,
        show_subjects=True
    )

@student_bp.route('/question_banks/<exam>/<subject>', endpoint='view_question_pdf')
def view_question_pdf(exam, subject):
    cur = mysql.connection.cursor()

    # Fetch ALL PDFs for this subject
    cur.execute(
        "SELECT pdf_file FROM question_bank WHERE exam=%s AND subject=%s",
        (exam, subject)
    )
    rows = cur.fetchall()
    cur.close()

    if rows:
        # For simplicity, if multiple PDFs exist, return first one (or you can loop in template)
        pdf_filename = rows[0]['pdf_file']
        from flask import send_from_directory
        return send_from_directory('static/question_pdfs', pdf_filename)
    else:
        return f"No question bank found for {exam} - {subject}", 404

# ----------------------------- Take Exam -----------------------------




@student_bp.route('/results')
@student_login_required
def results():
    student_id = session.get('user_id')
    cur = mysql.connection.cursor()
    
    # Get the latest exam result for this student
    cur.execute(
        "SELECT exam, subject, score, total_questions, taken_at "
        "FROM results WHERE student_id=%s ORDER BY taken_at DESC LIMIT 1",
        (student_id,)
    )
    result = cur.fetchone()
    cur.close()

    if result:
        return render_template('student/results.html', result=result)
    else:
        return render_template('student/results.html', result=None)



@student_bp.route('/feedback')
def feedback():
    return render_template("feedback.html")

@student_bp.route('/submit_feedback', methods=['POST'])
def submit_feedback():

    name = request.form['name']
    exam = request.form['exam']
    rating = request.form['rating']
    message = request.form['message']

    cursor = mysql.connection.cursor()

    cursor.execute("""
        INSERT INTO feedback(name,exam,rating,message)
        VALUES(%s,%s,%s,%s)
    """,(name,exam,rating,message))

    mysql.connection.commit()
    cursor.close()

    return redirect(url_for('student.dashboard'))



@student_bp.route('/recommendations')
@student_login_required
def recommendations():
    student_id = session['user_id']  # safe now

    cursor = mysql.connection.cursor(DictCursor)
    cursor.execute("""
        SELECT r.id, r.message, r.created_at, u.name AS examiner_name
        FROM recommendations r
        JOIN users u ON r.examiner_id = u.id
        WHERE r.student_id = %s
        ORDER BY r.created_at DESC
    """, (student_id,))
    recommendations = cursor.fetchall()
    cursor.close()

    return render_template('student/recommendations.html', recommendations=recommendations)

# ===============================
# Take Exam Page (Select Exam)
# ===============================
@student_bp.route('/take_exam')
def take_exam():
    return render_template('student/take_exam.html')


# ===============================
# Fetch Subjects for Exam
# ===============================
@student_bp.route('/get_subjects/<exam>')
def get_subjects(exam):
    print("API HIT - EXAM:", exam)   # ✅ ADD THIS LINE

    cursor = mysql.connection.cursor()

    cursor.execute(
        "SELECT DISTINCT subject FROM exam_questions WHERE exam=%s",
        (exam,)
    )

    subjects = [row['subject'] for row in cursor.fetchall()]

    print("SUBJECTS FOUND:", subjects)   # ✅ ADD THIS LINE

    cursor.close()
    return jsonify(subjects)


# ===============================
# Fetch Questions
# ===============================
@student_bp.route('/fetch_questions')
def fetch_questions():
    exam = request.args.get('exam')
    subject = request.args.get('subject')

    cursor = mysql.connection.cursor(DictCursor)

    cursor.execute("""
        SELECT * FROM exam_questions 
        WHERE exam=%s AND subject=%s
    """, (exam, subject))

    questions = list(cursor.fetchall())

    # Randomize questions
    random.shuffle(questions)


    return jsonify(questions)


# ===============================
# Submit Exam
# ===============================
@student_bp.route('/submit_exam', methods=['POST'])
def submit_exam():
    data = request.json
    answers = data.get('answers')
    exam = data.get('exam')
    subject = data.get('subject')

    cursor = mysql.connection.cursor(DictCursor)

    score = 0

    for qid, user_ans in answers.items():
        cursor.execute("SELECT answer FROM exam_questions WHERE id=%s", (qid,))
        correct = cursor.fetchone()['answer']

        if user_ans == correct:
            score += 1

    # ✅ FIX TOTAL COUNT (IMPORTANT)
    cursor.execute("""
        SELECT COUNT(*) as total FROM exam_questions 
        WHERE exam=%s AND subject=%s
    """, (exam, subject))

    total = cursor.fetchone()['total']

    # Save result
    student_id = session.get('user_id')

    cursor.execute("""
        INSERT INTO results (student_id, exam, subject, score, total_questions)
        VALUES (%s, %s, %s, %s, %s)
    """, (student_id, exam, subject, score, total))

    mysql.connection.commit()

    return jsonify({
        "score": score,
        "total": total
    })