from flask import Blueprint, render_template, request, redirect, url_for, flash, session
from werkzeug.security import generate_password_hash, check_password_hash

auth_bp = Blueprint('auth', __name__, template_folder='../templates')

# Default admin credentials
DEFAULT_ADMIN_EMAIL = "admin@portal.com"
DEFAULT_ADMIN_PASSWORD = "admin123"

# Default examiner credentials
DEFAULT_EXAMINER_EMAIL = "examiner@portal.com"
DEFAULT_EXAMINER_PASSWORD = "exam123"


# ---------------- LOGIN ----------------
@auth_bp.route('/login', methods=['GET', 'POST'])
def login():
    from app import mysql

    if request.method == 'POST':
        email = request.form.get('email')
        password = request.form.get('password')
        role = request.form.get('role')

        # ---------------- ADMIN LOGIN ----------------
        if role == 'admin':
            if email == DEFAULT_ADMIN_EMAIL and password == DEFAULT_ADMIN_PASSWORD:
                session['user_role'] = 'admin'
                session['admin_id'] = 1
                session['name'] = 'Admin'
                flash("Admin login successful!", "success")
                return redirect(url_for('admin.dashboard'))
            else:
                flash("Invalid admin credentials!", "danger")
                return redirect(url_for('auth.login'))

        # ---------------- EXAMINER LOGIN ----------------
        elif role == 'examiner':
            if email == DEFAULT_EXAMINER_EMAIL and password == DEFAULT_EXAMINER_PASSWORD:
                session['role'] = 'examiner'
                session['examiner_id'] = 1
                session['name'] = 'Examiner'
                flash("Examiner login successful!", "success")
                return redirect(url_for('examiner.dashboard'))
            else:
                flash("Invalid examiner credentials!", "danger")
                return redirect(url_for('auth.login'))

        # ---------------- STUDENT LOGIN ----------------
        elif role == 'student':
            cur = mysql.connection.cursor()
            cur.execute("SELECT * FROM users WHERE email=%s AND role='student'", (email,))
            student = cur.fetchone()

            if student:
                if check_password_hash(student['password'], password):
                    # ✅ consistent session key
                    session['role'] = 'student'
                    session['user_id'] = student['id']
                    session['name'] = student['name']
                    session['course'] = student.get('course', '')

                    flash("Student login successful!", "success")
                    cur.close()
                    return redirect(url_for('student.dashboard'))
                else:
                    flash("Invalid student password!", "danger")
            else:
                flash("Student account not found!", "danger")

            cur.close()
            return redirect(url_for('auth.login'))

        else:
            flash("Please select a role!", "danger")
            return redirect(url_for('auth.login'))

    return render_template('login.html')


# ---------------- REGISTER ----------------
@auth_bp.route('/register', methods=['GET', 'POST'])
def register():
    from app import mysql

    if request.method == 'POST':
        name = request.form.get('name')
        email = request.form.get('email')
        password = request.form.get('password')
        course = request.form.get('course')

        hashed_password = generate_password_hash(password)
        cur = mysql.connection.cursor()

        # Check existing email
        cur.execute("SELECT * FROM users WHERE email=%s", (email,))
        user = cur.fetchone()
        if user:
            flash("Email already registered!", "danger")
            cur.close()
            return redirect(url_for('auth.register'))

        # Insert new student
        cur.execute(
            "INSERT INTO users (name, email, password, role, course) VALUES (%s, %s, %s, %s, %s)",
            (name, email, hashed_password, 'student', course)
        )
        mysql.connection.commit()
        cur.close()

        flash("Registration successful! Please login.", "success")
        return redirect(url_for('auth.login'))

    return render_template('register.html')


# ---------------- LOGOUT ----------------
@auth_bp.route('/logout')
def logout():
    session.clear()
    flash("You have been logged out.", "success")
    return redirect(url_for('auth.login'))