from flask import Flask
from config import MYSQL_HOST, MYSQL_USER, MYSQL_PASSWORD, MYSQL_DB, SECRET_KEY
from extensions import mysql, session
from flask_mail import Mail

app = Flask(__name__)

app.config['MYSQL_HOST'] = MYSQL_HOST
app.config['MYSQL_USER'] = MYSQL_USER
app.config['MYSQL_PASSWORD'] = MYSQL_PASSWORD
app.config['MYSQL_DB'] = MYSQL_DB
app.secret_key = SECRET_KEY
app.config['SESSION_TYPE'] = 'filesystem'


app.config['MAIL_SERVER'] = 'smtp.gmail.com'
app.config['MAIL_PORT'] = 587
app.config['MAIL_USE_TLS'] = True
app.config['MAIL_USERNAME'] = 'Prajwalmaka777@gmail.com'
app.config['MAIL_PASSWORD'] = 'guks qmxp fwck fhbc'  

mail = Mail(app)

mysql.init_app(app)
session.init_app(app)

# Import routes after initializing extensions
from routes.auth_routes import auth_bp
from routes.user_routes import user_bp
from routes.incident_routes import incident_bp
from routes.sos_routes import sos_bp



app.register_blueprint(auth_bp)
app.register_blueprint(user_bp)
app.register_blueprint(incident_bp)
app.register_blueprint(sos_bp)


@app.route('/')
def home():
    return "<h1>Welcome to Women Safety Website</h1><a href='/register'>Register</a> | <a href='/login'>Login</a>"

if __name__ == '__main__':
    app.run(debug=True)
