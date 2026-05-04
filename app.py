from flask import Flask, render_template, session, redirect, url_for, flash
from db import mysql

# -----------------------------
# Initialize Flask app
# -----------------------------
app = Flask(__name__)
app.secret_key = "replace_with_a_strong_secret_key"

# -----------------------------
# MySQL Configuration
# -----------------------------
app.config['MYSQL_HOST'] = 'localhost'
app.config['MYSQL_USER'] = 'root'
app.config['MYSQL_PASSWORD'] = 'Appu2005'
app.config['MYSQL_DB'] = 'competitive_exam_portal'
app.config['MYSQL_CURSORCLASS'] = 'DictCursor'

mysql.init_app(app)

# -----------------------------
# Import Blueprints
# -----------------------------
from routes.auth_routes import auth_bp
from routes.admin_routes import admin_bp
from routes.examiner_routes import examiner_bp
from routes.student_routes import student_bp

# -----------------------------
# Register Blueprints
# -----------------------------
app.register_blueprint(auth_bp)
app.register_blueprint(admin_bp, url_prefix='/admin')
app.register_blueprint(examiner_bp, url_prefix='/examiner')
app.register_blueprint(student_bp)



# -----------------------------
# Public Routes
# -----------------------------
@app.route('/')
def home():
    return render_template('home.html')

@app.route('/about')
def about():
    return render_template('about.html')

@app.route('/faq')
def faq():
    return render_template('faq.html')



# -----------------------------
# Logout Route
# -----------------------------
@app.route('/logout')
def logout():
    session.clear()
    flash("Logged out successfully.", "success")
    return redirect(url_for('home'))

# -----------------------------
# Run App
# -----------------------------
if __name__ == "__main__":
    app.run(debug=True)