from flask import Blueprint, render_template, request, redirect, session, flash
from werkzeug.utils import secure_filename
import os
from extensions import mysql

incident_bp = Blueprint('incident', __name__)

UPLOAD_FOLDER = 'static/uploads'

@incident_bp.route('/report_incident', methods=['GET', 'POST'])
def report_incident():
    if 'user_id' not in session:
        return redirect('/login')

    if request.method == 'POST':
        user_id = session['user_id']
        category = request.form['category']
        description = request.form['description']
        location = request.form['location']
        file = request.files['media']

        media_url = None
        if file and file.filename != '':
            filename = secure_filename(file.filename)
            file_path = os.path.join(UPLOAD_FOLDER, filename)
            file.save(file_path)
            media_url = file_path

        cur = mysql.connection.cursor()
        cur.execute("INSERT INTO incident_reports (user_id, category, description, media_url, location) VALUES (%s, %s, %s, %s, %s)",
                    (user_id, category, description, media_url, location))
        mysql.connection.commit()
        cur.close()

        flash("Incident reported successfully.")
        return redirect('/user/dashboard')

    return render_template('report_incident.html')
