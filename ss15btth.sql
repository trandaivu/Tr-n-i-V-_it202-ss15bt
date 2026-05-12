create database ss15btth;
use ss15btth;

create table students(
student_id VARCHAR(5) PRIMARY KEY,
full_name VARCHAR(50) NOT NULL,
total_debt DECIMAL(10,2) DEFAULT 0 
);

create table subjects(
subject_id VARCHAR(5) PRIMARY KEY,
subject_name VARCHAR(50)NOT NULL ,
credits INT CHECK (credits> 0)
);

create table grades(
student_id VARCHAR(5) ,
subject_id VARCHAR(5) ,
score DECIMAL(4,2) CHECK (score BETWEEN 0 AND 10),
primary key (student_id,subject_id),
foreign key(student_id) references students(student_id),
foreign key(subject_id) references subjects(subject_id)
);

create table grade_log(
log_id INT PRIMARY KEY auto_increment,
student_id VARCHAR(5) ,
old_score DECIMAL(4,2),
new_score DECIMAL(4,2),
change_date DATETIME DEFAULT CURRENT_TIMESTAMP,
foreign key (student_id) references students(student_id)

);

-- Câu 1
DELIMITER $$

CREATE TRIGGER tg_check_score
BEFORE INSERT ON grades
FOR EACH ROW
BEGIN
    IF NEW.score < 0 THEN
        SET NEW.score = 0;
    END IF;
    IF NEW.score > 10 THEN
        SET NEW.score = 10;
    END IF;
END$$

DELIMITER ;

-- câu 2 

START TRANSACTION;

INSERT INTO students(student_id, full_name)
VALUES ('SV02', 'Ha Bich Ngoc');

UPDATE students
SET total_debt = 5000000
WHERE student_id = 'SV02';

COMMIT;

-- câu 3 


DELIMITER $$

CREATE TRIGGER tg_log_grade_update
AFTER UPDATE ON grades
FOR EACH ROW
BEGIN
   
    IF OLD.score <> NEW.score THEN
        INSERT INTO grade_log(student_id,old_score,new_score,change_date)
        VALUES(NEW.student_id,OLD.score,NEW.score,NOW()
        );
    END IF;
END$$

DELIMITER ;