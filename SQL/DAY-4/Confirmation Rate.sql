CREATE TABLE Signups (
    user_id INT,
    time_stamp DATETIME
);

CREATE TABLE Confirmations (
    user_id INT,
    time_stamp DATETIME,
    action VARCHAR(20)
);

INSERT INTO Signups (user_id, time_stamp) VALUES
(3, '2020-03-21'),
(7, '2020-01-04'),
(2, '2020-07-29'),
(6, '2020-12-09');

INSERT INTO Confirmations (user_id, time_stamp, action) VALUES
(3, '2021-01-06', 'timeout'),
(3, '2021-07-14', 'timeout'),
(7, '2021-06-12', 'confirmed'),
(7, '2021-06-13', 'confirmed'),
(7, '2021-06-14', 'confirmed'),
(2, '2021-01-22', 'confirmed'),
(2, '2021-02-28', 'timeout');

select * from signups;
select * from Confirmations;

SELECT
    s.user_id,
    ROUND(
        AVG(CASE WHEN c.action = 'confirmed' THEN 1.0 ELSE 0.0 END),
        2
    ) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
    ON s.user_id = c.user_id
GROUP BY s.user_id;