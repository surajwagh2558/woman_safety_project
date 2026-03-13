from flask import Blueprint, render_template, redirect, session, request, flash
from extensions import mysql


user_bp = Blueprint('user', __name__)

# User Dashboard
@user_bp.route('/user/dashboard')
def user_dashboard():
    if 'user_id' not in session or session.get('role') != 'user':
        return redirect('/login')

    user_id = session['user_id']
    cur = mysql.connection.cursor()
    cur.execute("SELECT * FROM trusted_contacts WHERE user_id = %s", (user_id,))
    contacts = cur.fetchall()
    cur.close()

    return render_template('dashboard_user.html', name=session['name'], contacts=contacts)

# Add Trusted Contact
@user_bp.route('/user/add_contact', methods=['POST'])
def add_contact():
    if 'user_id' not in session:
        return redirect('/login')

    user_id = session['user_id']
    name = request.form['name']
    mobile = request.form['mobile']
    relation = request.form['relation']

    cur = mysql.connection.cursor()
    cur.execute("INSERT INTO trusted_contacts (user_id, name, mobile, relation) VALUES (%s, %s, %s, %s)",
                (user_id, name, mobile, relation))
    mysql.connection.commit()
    cur.close()

    flash('Trusted contact added successfully.')
    return redirect('/user/dashboard')
