CREATE TABLE dbo.Scores (
    id INT PRIMARY KEY,
    score DECIMAL(4, 2)
);

INSERT INTO dbo.Scores (id, score) VALUES
(1, 3.5),
(2, 3.65),
(3, 4.0),
(4, 3.85),
(5, 4.0),
(6, 3.65);

Select * from scores;

Select *,dense_rank() over(order by score desc) rn
from scores;