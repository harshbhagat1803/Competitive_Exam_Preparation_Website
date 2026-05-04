from flask import Blueprint, render_template, session, redirect, url_for, send_file, request, flash

import csv
import io
import os

# Blueprint
examiner_bp = Blueprint(
    'examiner',
    __name__,
    template_folder='../templates/examiner'
)

UPLOAD_FOLDER = "static/question_pdfs"

# Create folder if not exists
os.makedirs(UPLOAD_FOLDER, exist_ok=True)


# -------------------------------
# Examiner Dashboard
# -------------------------------
@examiner_bp.route('/dashboard')
def dashboard():

    if 'examiner_id' not in session:
        return redirect(url_for('auth.login'))

    from app import mysql
    cursor = mysql.connection.cursor()

    # Total Students
    cursor.execute("SELECT COUNT(*) AS total_students FROM users WHERE role='student'")
    total_students = cursor.fetchone()['total_students']

    # Total Question Banks
    cursor.execute("SELECT COUNT(*) AS total_questions FROM question_bank")
    total_questions = cursor.fetchone()['total_questions']

    cursor.close()

    return render_template(
        'examiner/dashboard.html',
        total_students=total_students,
        total_questions=total_questions
    )


from db import mysql   

@examiner_bp.route('/lectures')
def manage_lectures():
    import MySQLdb.cursors
    cursor = mysql.connection.cursor(MySQLdb.cursors.DictCursor)
    cursor.execute("SELECT * FROM lectures")
    lectures = cursor.fetchall()
    cursor.close()

    return render_template('examiner/manage_lectures.html', lectures=lectures)

@examiner_bp.route('/add-lecture', methods=['GET', 'POST'])
def add_lecture():
    if request.method == 'POST':
        title = request.form['title']
        desc = request.form['description']
        link = request.form['youtube_link']

        cursor = mysql.connection.cursor()
        cursor.execute(
            "INSERT INTO lectures (title, description, youtube_link) VALUES (%s, %s, %s)",
            (title, desc, link)
        )
        mysql.connection.commit()
        cursor.close()

        return redirect('/examiner/lectures')

    return render_template('examiner/add_lecture.html')

@examiner_bp.route('/delete-lecture/<int:id>')
def delete_lecture(id):
    import MySQLdb.cursors
    cursor = mysql.connection.cursor(MySQLdb.cursors.DictCursor)
    cursor.execute("DELETE FROM lectures WHERE id = %s", (id,))
    mysql.connection.commit()
    cursor.close()

    return redirect('/examiner/lectures')

@examiner_bp.route('/edit-lecture/<int:id>', methods=['GET', 'POST'])
def edit_lecture(id):
    import MySQLdb.cursors
    cursor = mysql.connection.cursor(MySQLdb.cursors.DictCursor)
    if request.method == 'POST':
        title = request.form['title']
        desc = request.form['description']
        link = request.form['youtube_link']

        cursor.execute("""
            UPDATE lectures 
            SET title=%s, description=%s, youtube_link=%s 
            WHERE id=%s
        """, (title, desc, link, id))

        mysql.connection.commit()
        cursor.close()

        return redirect('/examiner/lectures')

    cursor.execute("SELECT * FROM lectures WHERE id=%s", (id,))
    lecture = cursor.fetchone()
    cursor.close()

    return render_template('examiner/edit_lecture.html', lecture=lecture)

# -------------------------------
# View Students
# -------------------------------
from MySQLdb.cursors import DictCursor

@examiner_bp.route('/view_students')
def view_students():
    if 'examiner_id' not in session:
        return redirect(url_for('auth.login'))

    from app import mysql
    cursor = mysql.connection.cursor(DictCursor)  # <-- DictCursor
    cursor.execute("""
        SELECT id, name, email, course
        FROM users
        WHERE role='student'
    """)
    students = cursor.fetchall()  # now each row is a dict
    cursor.close()

    # Debug check
    print("Students fetched:", students)

    return render_template(
        'examiner/view_students.html',
        students=students
    )

# -------------------------------
# Download Student CSV
# -------------------------------
@examiner_bp.route('/download_students')
def download_students():

    if 'examiner_id' not in session:
        return redirect(url_for('auth.login'))

    from app import mysql
    cursor = mysql.connection.cursor()

    cursor.execute("""
        SELECT id, name, email, course
        FROM users
        WHERE role='student'
    """)

    students = cursor.fetchall()
    cursor.close()

    output = io.StringIO()
    writer = csv.writer(output)

    writer.writerow(['ID','Name','Email','Course'])

    for student in students:
        writer.writerow(student)

    output.seek(0)

    return send_file(
        io.BytesIO(output.getvalue().encode()),
        mimetype='text/csv',
        as_attachment=True,
        download_name='students_report.csv'
    )


# -------------------------------
# Manage Question Bank
# -------------------------------
@examiner_bp.route('/manage_question_bank', methods=['GET','POST'])
def manage_question_bank():

    if 'examiner_id' not in session:
        return redirect(url_for('auth.login'))

    from app import mysql
    cursor = mysql.connection.cursor()

    # Upload PDF
    if request.method == 'POST':

        exam = request.form.get('exam')
        subject = request.form.get('subject')
        pdf = request.files.get('pdf')

        if pdf and pdf.filename != "":

            filename = pdf.filename
            filepath = os.path.join(UPLOAD_FOLDER, filename)

            pdf.save(filepath)

            cursor.execute("""
                INSERT INTO question_bank (exam,subject,pdf_file)
                VALUES (%s,%s,%s)
            """,(exam,subject,filename))

            mysql.connection.commit()

            flash("Question Bank Uploaded Successfully!", "success")

        else:
            flash("Please select a PDF file", "danger")

    # Fetch all question banks
    cursor.execute("SELECT * FROM question_bank")
    question_banks = cursor.fetchall()

    cursor.close()

    return render_template(
        'examiner/manage_question_bank.html',
        question_banks=question_banks
    )


# -------------------------------
# Delete Question Bank
# -------------------------------
@examiner_bp.route('/delete_question/<int:id>')
def delete_question(id):

    if 'examiner_id' not in session:
        return redirect(url_for('auth.login'))

    from app import mysql
    import os

    UPLOAD_FOLDER = 'static/question_pdfs'  # make sure this matches your folder

    cursor = mysql.connection.cursor()

    # Get filename before deleting
    cursor.execute("SELECT pdf_file FROM question_bank WHERE id=%s", (id,))
    file = cursor.fetchone()

    if file:
        filepath = os.path.join(UPLOAD_FOLDER, file['pdf_file'])  # <-- FIXED

        if os.path.exists(filepath):
            os.remove(filepath)

    # Delete from database
    cursor.execute("DELETE FROM question_bank WHERE id=%s", (id,))
    mysql.connection.commit()
    cursor.close()

    flash("Question Bank Deleted Successfully", "danger")
    return redirect(url_for('examiner.manage_question_bank'))

@examiner_bp.route('/view_feedback')
def view_feedback():

    if 'examiner_id' not in session:
        return redirect(url_for('auth.login'))

    from app import mysql  # <-- Add this line

    cursor = mysql.connection.cursor()
    cursor.execute("SELECT * FROM feedback ORDER BY created_at DESC")
    feedbacks = cursor.fetchall()
    cursor.close()

    return render_template("examiner_feedback.html", feedbacks=feedbacks)


@examiner_bp.route('/give_recommendation', methods=['GET'])
def give_recommendation():
    if 'examiner_id' not in session:
        return redirect(url_for('auth.login'))

    from app import mysql
    from MySQLdb.cursors import DictCursor

    cursor = mysql.connection.cursor(DictCursor)
    cursor.execute("SELECT id, name, email FROM users WHERE role='student'")
    students = cursor.fetchall()
    cursor.close()

    return render_template("give_recommendation.html", students=students)

@examiner_bp.route('/submit_recommendation', methods=['POST'])
def submit_recommendation():
    if 'examiner_id' not in session:
        return redirect(url_for('auth.login'))

    student_id = request.form.get('student_id')
    recommendation = request.form.get('recommendation')
    examiner_id = session['examiner_id']   # ✅ REQUIRED

    if not student_id or not recommendation:
        flash("All fields are required", "danger")
        return redirect(url_for('examiner.give_recommendation'))

    from app import mysql
    cursor = mysql.connection.cursor()

    cursor.execute("""
        INSERT INTO recommendations (student_id, examiner_id, message)
        VALUES (%s, %s, %s)
    """, (student_id, examiner_id, recommendation))  # ✅ FIX

    mysql.connection.commit()
    cursor.close()

    flash("Recommendation submitted successfully!", "success")
    return redirect(url_for('examiner.give_recommendation'))
