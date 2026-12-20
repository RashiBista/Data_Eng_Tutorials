import psycopg2 as pg

conn = pg.connect(
    host="localhost",
    port=5432,
    user="postgres",
    database = "Data_Eng_v",
    password = 'Oxygen816?'
)

cursor = conn.cursor() #creates a cursor to execute SQL

cursor.execute("SELECT version();")  # TO execute SQL query
result = cursor.fetchone()  #fetches one result
print(result)

cursor.close()  #closing cursor
conn.close()    #closing db connection\
