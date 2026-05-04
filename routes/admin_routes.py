from flask import Blueprint, render_template, redirect, url_for, session, flash, request
from functools import wraps
from db import mysql  # Import MySQL connection from db.py (avoids circular import)

# Blueprint for admin routes
admin_bp = Blueprint('admin', __name__, url_prefix='/admin', template_folder='../templates/admin')

# ----------------------------
# Decorator to check admin login
# ----------------------------
def admin_login_required(f):
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if 'user_role' not in session or session['user_role'] != 'admin':
            flash("You need to be logged in as admin to access this page.", "danger")
            return redirect(url_for('auth.login'))
        return f(*args, **kwargs)
    return decorated_function

# ----------------------------
# Admin Dashboard
# ----------------------------
@admin_bp.route('/dashboard')
@admin_login_required
def dashboard():
    cursor = mysql.connection.cursor()
    
    # Count total students
    cursor.execute("SELECT COUNT(*) AS total FROM users WHERE role = 'student'")
    total_students = cursor.fetchone()['total']
    
    # Count total examiners
    cursor.execute("SELECT COUNT(*) AS total FROM users WHERE role = 'examiner'")
    total_examiners = cursor.fetchone()['total']
    
    cursor.close()
    
    return render_template('admin/dashboard.html', total_students=total_students, total_examiners=total_examiners)

# ----------------------------
# Manage Students Page
# ----------------------------
# ----------------------------
# Manage Students Page
# ----------------------------
@admin_bp.route('/manage_students')
@admin_login_required
def manage_students():
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT id, name, email FROM users WHERE role = 'student'")
    students = cursor.fetchall()
    cursor.close()
    
    # Convert results to list of dicts
    students_list = [
        {
            'id': s['id'],
            'name': s['name'],
            'email': s['email']
        } for s in students
    ]
    
    return render_template('admin/manage_students.html', students=students_list)

# ----------------------------
# Edit Student Page
# ----------------------------
@admin_bp.route('/edit_student/<int:student_id>', methods=['GET', 'POST'])
@admin_login_required
def edit_student(student_id):
    cursor = mysql.connection.cursor()
    
    # Fetch student info
    cursor.execute("SELECT id, name, email FROM users WHERE id = %s AND role='student'", (student_id,))
    student = cursor.fetchone()
    cursor.close()
    
    if not student:
        flash("Student not found.", "danger")
        return redirect(url_for('admin.manage_students'))

    # If POST request, handle update (optional)
    # ...

    # Convert to dict
    student_dict = {
        'id': student['id'],
        'name': student['name'],
        'email': student['email']
    }

    return render_template('admin/edit_student.html', student=student_dict)

# ----------------------------
# Delete Student
# ----------------------------
@admin_bp.route('/delete_student/<int:student_id>', methods=['POST', 'GET'])
@admin_login_required
def delete_student(student_id):
    cursor = mysql.connection.cursor()
    
    # Check if student exists
    cursor.execute("SELECT id FROM users WHERE id=%s AND role='student'", (student_id,))
    student = cursor.fetchone()
    
    if not student:
        cursor.close()
        flash("Student not found.", "danger")
        return redirect(url_for('admin.manage_students'))
    
    # Delete student
    cursor.execute("DELETE FROM users WHERE id=%s AND role='student'", (student_id,))
    mysql.connection.commit()
    cursor.close()
    
    flash("Student deleted successfully.", "success")
    return redirect(url_for('admin.manage_students'))

# ----------------------------
# Manage Examiners Page
# ----------------------------
@admin_bp.route('/manage_examiners')
@admin_login_required
def manage_examiners():
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT id, name, email FROM users WHERE role = 'examiner'")
    examiners = cursor.fetchall()
    cursor.close()
    
    examiners_list = [
        {
            'id': e['id'],
            'name': e['name'],
            'email': e['email']
        } for e in examiners
    ]
    
    return render_template('admin/manage_examiners.html', examiners=examiners_list)

# ----------------------------
# Edit Examiner
# ----------------------------
@admin_bp.route('/edit_examiner/<int:examiner_id>', methods=['GET', 'POST'])
@admin_login_required
def edit_examiner(examiner_id):
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT id, name, email FROM users WHERE id=%s AND role='examiner'", (examiner_id,))
    examiner = cursor.fetchone()

    if not examiner:
        cursor.close()
        flash("Examiner not found.", "danger")
        return redirect(url_for('admin.manage_examiners'))

    if request.method == 'POST':
        name = request.form['name']
        email = request.form['email']

        cursor.execute(
            "UPDATE users SET name=%s, email=%s WHERE id=%s AND role='examiner'",
            (name, email, examiner_id)
        )
        mysql.connection.commit()
        cursor.close()
        flash("Examiner updated successfully.", "success")
        return redirect(url_for('admin.manage_examiners'))

    cursor.close()
    return render_template('admin/edit_examiner.html', examiner={
        'id': examiner[0],
        'name': examiner[1],
        'email': examiner[2]
    })


# ----------------------------
# Delete Examiner
# ----------------------------
@admin_bp.route('/delete_examiner/<int:examiner_id>', methods=['POST', 'GET'])
@admin_login_required
def delete_examiner(examiner_id):
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT id FROM users WHERE id=%s AND role='examiner'", (examiner_id,))
    examiner = cursor.fetchone()

    if not examiner:
        cursor.close()
        flash("Examiner not found.", "danger")
        return redirect(url_for('admin.manage_examiners'))

    cursor.execute("DELETE FROM users WHERE id=%s AND role='examiner'", (examiner_id,))
    mysql.connection.commit()
    cursor.close()

    flash("Examiner deleted successfully.", "success")
    return redirect(url_for('admin.manage_examiners'))