CREATE TABLE student (
    clg_id int,
    student_name VARCHAR(100),
    roll_no VARCHAR(20),
    attendance INT,
    mob_no VARCHAR(15),
    email VARCHAR(100)
);

select * from student 


INSERT INTO student (clg_id,student_name, roll_no, attendance, mob_no, email)
VALUES
(2,'Aarav Sharma', 'R101', 85, '9876543210', 'aarav.sharma@example.com'),
(3,'Isha Mehta', 'R102', 90, '9876543211', 'isha.mehta@example.com'),
(5,'Rohan Verma', 'R103', 78, '9876543212', 'rohan.verma@example.com'),
(6,'Ananya Desai', 'R104', 92, '9876543213', 'ananya.desai@example.com'),
(8,'Kunal Joshi', 'R105', 88, '9876543214', 'kunal.joshi@example.com'),
(7,'Tanya Singh', 'R106', 81, '9876543215', 'tanya.singh@example.com'),
(9,'Yash Raj', 'R107', 75, '9876543216', 'yash.raj@example.com'),
(12,'Neha Gupta', 'R108', 95, '9876543217', 'neha.gupta@example.com'),
(100,'Ritika Kapoor', 'R109', 80, '9876543218', 'ritika.kapoor@example.com'),
(2,'Aman Khan', 'R110', 89, '9876543219', 'aman.khan@example.com');

select * from college;

create or replace function stud_count_increase()
 RETURNS TRIGGER AS $$
  BEGIN 
		update college set stud_count = stud_count + 1 where id = new.clg_id ;
		return new;
  END;
  $$ language plpgsql;


  create trigger trigger_stud_count_increase
  after insert on student
  for each row 
  execute function stud_count_increase();


INSERT INTO student (student_name, roll_no, clg_id, attendance, mob_no, email)
VALUES ('nidhi yog', 'R100', 12, 45, '9876543210', 'nidhi.sharma@example.com');


select * from college where id = 12;




-----decrement trigger

create or replace function stud_count_decrease()
 RETURNS TRIGGER AS $$
  BEGIN 
		update college set stud_count = stud_count - 1 where id = old.clg_id ;

		update college set dept_count = dept_count -1 where id  = old.clg_id;

		IF OLD.attendance < 50 THEN
        RAISE NOTICE 'Student had very low attendance.';
    END IF;
		
		return old;
  END;
  $$ language plpgsql;


create trigger trigger_stud_count_decrease
after delete on student
for each row 
execute function stud_count_decrease();


select * from college where id = 6


select * from student

delete from student where clg_id = 6



----trigger 3
select * from books


create or replace function check_book_borrow()
RETURNS TRIGGER AS $$
 BEGIN
    IF NEW.id = NEW.clg_id THEN
        RAISE NOTICE 'Book borrowed';
    ELSE
        RAISE NOTICE 'Not matched with college ID';
    END IF;
	IF NEW.name IS NULL THEN
        RAISE EXCEPTION 'Error: name is required to borrow books';
    END IF;

	if new.price >700 then
	 raise exception 'price is too high';
	 end if;

    RETURN NEW;
 END;

 $$ language plpgsql;


CREATE TRIGGER trg_check_book_borrow
BEFORE INSERT ON books
FOR EACH ROW
EXECUTE FUNCTION check_book_borrow();

-----trigger 4
CREATE OR REPLACE FUNCTION check_professor_count()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.prof_count < 70 THEN
        RAISE NOTICE 'Professor count is below 70. Need to hire more professors for college ID: %', NEW.id;
    END IF;

	IF NEW.prof_count < 10 THEN
        RAISE EXCEPTION 'Professor count cannot be less than 10 for college ID: %', NEW.id;
    END IF;

    IF NEW.dept_count > 10 THEN
        RAISE NOTICE 'Department count is high (>10) for college ID: %', NEW.id;
    END IF;

	RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER trg_check_professor_count
AFTER INSERT OR UPDATE ON college
FOR EACH ROW
EXECUTE FUNCTION check_professor_count();

UPDATE college SET prof_count = 65 WHERE id = 1;

