import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="YOUR_PASSWORD",
    database="LittleLemonDB"
)

cursor = connection.cursor()

cursor.callproc('GetMaxQuantity')

for result in cursor.stored_results():
    print(result.fetchall())

cursor.callproc('AddBooking', [10, 1, '2025-06-01', 4])
connection.commit()

print("Stored procedures executed successfully")
