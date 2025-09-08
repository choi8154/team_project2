import pymysql
from faker import Faker
import random

connection = pymysql.connect(
    host='localhost',
    user='root',
    password='dain8154',
    db='workout_plan_db',
    charset='utf8mb4',
    cursorclass=pymysql.cursors.DictCursor
)

faker = Faker('ko-KR')

with connection.cursor() as cursor:

    #이름, 몸무게, 키 랜덥값 삽입
    sql="""INSERT INTO Users(name, weight, height) 
        values (%s, %s, %s)"""
    for _ in range(20):
        name = faker.name()
        weight = random.randint(40, 150)
        height = random.randint(140, 200)
        cursor.execute(sql, (name, weight, height))
    connection.commit()
    cursor.close

    #나이 옵션과 성별 옵션 추가
    sql = """ALTER TABLE Users ADD COLUMN age INT,
        ADD COLUMN gender ENUM('mail', 'femail');"""
    cursor.execute(sql)
    connection.commit()
    cursor.close()

    # 나이와 성별 필드에 렌덤값 삽입
    sql="""UPDATE Users
        SET age = %s, gender = %s WHERE user_id = %s"""
    for i in range(20):
        name = faker.name()
        age = random.randint(16, 80)
        gender = random.choice(['mail','femail'])
        cursor.execute(sql, (age, gender, i))
    connection.commit()
    cursor.close

