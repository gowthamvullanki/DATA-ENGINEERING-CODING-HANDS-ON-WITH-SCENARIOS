CREATE TABLE dbo.Courses (
    student VARCHAR(50),
    class VARCHAR(50),
    CONSTRAINT PK_Courses PRIMARY KEY (student, class)
);

INSERT INTO dbo.Courses (student, class) VALUES
('A', 'Math'),
('B', 'English'),
('C', 'Math'),
('D', 'Biology'),
('E', 'Math'),
('F', 'Computer'),
('G', 'Math'),
('H', 'Math'),
('I', 'Math');

select * from courses;

select class from courses
group by class
having count(class)>=5;