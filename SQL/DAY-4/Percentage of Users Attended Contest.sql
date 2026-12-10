CREATE TABLE Users (
    user_id INT,
    user_name VARCHAR(50)
);

CREATE TABLE Register (
    contest_id INT,
    user_id INT
);

INSERT INTO Users (user_id, user_name) VALUES
(6, 'Alice'),
(2, 'Bob'),
(7, 'Alex');

INSERT INTO Register (contest_id, user_id) VALUES
(215, 6),
(209, 2),
(208, 2),
(210, 6),
(208, 6),
(209, 7),
(209, 6),
(215, 7),
(208, 7),
(210, 2),
(207, 2),
(210, 7);

select * from users;
select * from register;

SELECT
    contest_id,
    cast((COUNT(user_id) * 100.0 / (SELECT COUNT(*) FROM Users)) as decimal(5,2)) AS percentage
FROM Register
GROUP BY contest_id
ORDER BY percentage DESC, contest_id ASC;
