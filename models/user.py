import mysql.connector
from config import DB_CONFIG
from werkzeug.security import generate_password_hash, check_password_hash

# ---------- User Class ----------
class User:
    def __init__(self, id=None, name=None, email=None, password=None, role=None, course=None):
        self.id = id
        self.name = name
        self.email = email
        self.password = password
        self.role = role
        self.course = course

    # ---------- Create User ----------
    @staticmethod
    def create(user):
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor()
        query = "INSERT INTO users (name, email, password, role, course) VALUES (%s, %s, %s, %s, %s)"
        cursor.execute(query, (user.name, user.email, user.password, user.role, user.course))
        conn.commit()
        cursor.close()
        conn.close()

    # ---------- Get User by Email ----------
    @staticmethod
    def get_by_email(email):
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        query = "SELECT * FROM users WHERE email = %s"
        cursor.execute(query, (email,))
        row = cursor.fetchone()
        cursor.close()
        conn.close()
        if row:
            return User(**row)
        return None

    # ---------- Get All Users ----------
    @staticmethod
    def get_all():
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        query = "SELECT * FROM users"
        cursor.execute(query)
        rows = cursor.fetchall()
        cursor.close()
        conn.close()
        return [User(**row) for row in rows]

    # ---------- Update User ----------
    @staticmethod
    def update(user):
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor()
        query = "UPDATE users SET name=%s, email=%s, password=%s, role=%s, course=%s WHERE id=%s"
        cursor.execute(query, (user.name, user.email, user.password, user.role, user.course, user.id))
        conn.commit()
        cursor.close()
        conn.close()

    # ---------- Delete User ----------
    @staticmethod
    def delete(user_id):
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor()
        query = "DELETE FROM users WHERE id=%s"
        cursor.execute(query, (user_id,))
        conn.commit()
        cursor.close()
        conn.close()