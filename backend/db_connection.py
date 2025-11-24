import pymysql

def get_db_connection():
    return pymysql.connect(
        host="localhost",
        user="root",
        password="4523",
        database="tracking",
        cursorclass=pymysql.cursors.Cursor
    )
