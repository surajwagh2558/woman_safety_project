# extensions.py
from flask_mysqldb import MySQL
from flask_session import Session
import smtplib
from email.mime.text import MIMEText
from flask_mail import Mail


mysql = MySQL()
session = Session()
mail = Mail() 


def send_emergency_email(to_email, subject, message):
    sender = "prajwalmaka777@gmail.com"
    password = "guks qmxp fwck fhbc"

    msg = MIMEText(message)
    msg['Subject'] = subject
    msg['From'] = sender
    msg['To'] = to_email

    with smtplib.SMTP_SSL("smtp.gmail.com", 465) as server:
        server.login(sender, password)
        server.sendmail(sender, to_email, msg.as_string())
