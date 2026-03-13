from flask import Blueprint, render_template, request, session, redirect, flash, jsonify
from extensions import mysql, send_emergency_email, mail
from flask_mail import Message
from datetime import datetime

sos_bp = Blueprint('sos', __name__)

@sos_bp.route('/sos_alert', methods=['POST'])
def send_alert():
    if 'user_id' not in session:
        return jsonify({'message': 'User not logged in'}), 401

    # Safely check JSON type
    if request.content_type != 'application/json':
        return jsonify({'message': 'Content-Type must be application/json'}), 400

    data = request.get_json(silent=True)
    if not data:
        return jsonify({'message': 'Invalid JSON data'}), 400

    latitude = data.get('latitude')
    longitude = data.get('longitude')

    if not latitude or not longitude:
        return jsonify({'message': 'Missing location data'}), 400

    # continue your database and mail logic
    user_id = session['user_id']
    cursor = mysql.connection.cursor()

    cursor.execute("SELECT name FROM users WHERE id = %s", (user_id,))
    user = cursor.fetchone()
    if not user:
        return jsonify({'message': 'User not found'}), 404

    user_name = user[0]

    cursor.execute("SELECT name, email FROM trusted_contacts WHERE user_id = %s", (user_id,))
    contacts = cursor.fetchall()

    for contact in contacts:
        contact_name, contact_email = contact

        msg = Message("Emergency Alert!",
                      sender="your_email@example.com",  # Replace with actual
                      recipients=[contact_email])
        msg.body = f"""
Hello {contact_name},

{user_name} has triggered an emergency alert!

Location: https://www.google.com/maps?q={latitude},{longitude}
Date & Time: Now

Please check on them immediately.

- Women Safety App
"""
        mail.send(msg)

    return jsonify({'message': 'SOS Alert sent to all trusted contacts!'})