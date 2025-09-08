-- 유저 테이블
CREATE TABLE Users(
user_id int auto_increment primary key,
name VARCHAR(50),
weight DECIMAL(5,2),
height DECIMAL(5,2),
muscle_mass DECIMAL(5,2)
);

-- 운동 시간 테이블
CREATE TABLE Workout_Sessions(
session_id INT PRIMARY KEY,
user_id INT,
start_time DATETIME,
end_time DATETIME,
total_calories_burned DECIMAL(6,2),
FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- 운동
CREATE TABLE Exercises(
exercise_id int PRIMARY KEY,
exercise_name VARCHAR(100),
categlory VARCHAR(50),
target_area VARCHAR(50)
);

-- 운동 계획
CREATE TABLE Workout_Plans(
plan_id int primary key,
session_id int,
exercise_id int,
sets int,
rest_time int,
FOREIGN KEY (session_id) REFERENCES Workout_Sessions(session_id),
FOREIGN KEY (exercise_id) REFERENCES Exercises(exercise_id)
);

-- BMI 데이터
CREATE TABLE BMI_Data(
bmi_id int primary key,
user_id int,
bmi_value int,
carb_ratio decimal(5,2),
protein_ratio decimal(5,2),
fat_ratio decimal(5,2),
FOREIGN KEY (bmi_value) REFERENCES Users(user_id)
);

-- 식단 추천
CREATE TABLE Diet_Recommendations(
diet_id int primary key,
bmi_id int,
meal_plan text,
FOREIGN KEY (bmi_id) REFERENCES BMI_Data(bmi_id)
);