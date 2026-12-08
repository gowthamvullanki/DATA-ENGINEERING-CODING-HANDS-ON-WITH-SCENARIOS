CREATE TABLE dbo.Activity (
    player_id INT NOT NULL,
    device_id INT NOT NULL,
    event_date DATE NOT NULL,
    games_played INT NOT NULL,
    CONSTRAINT PK_Activity PRIMARY KEY (player_id, event_date)
);

INSERT INTO dbo.Activity (player_id, device_id, event_date, games_played) VALUES
(1, 2, '2016-03-01', 5),
(1, 2, '2016-05-02', 6),
(2, 3, '2017-06-25', 1),
(3, 1, '2016-03-02', 0),
(3, 4, '2018-07-03', 5);

select * from activity;

--SQL query to report the first login date for each player.
select player_id,min(event_date) as firstlogin from dbo.Activity
group by player_id;

--SQL query to report the device that is first logged in for each player.
WITH FirstLogin AS (
    SELECT
        player_id,
        device_id,
        ROW_NUMBER() OVER (
            PARTITION BY player_id
            ORDER BY event_date ASC
        ) AS rn
    FROM dbo.Activity
)
SELECT
    player_id,
    device_id
FROM FirstLogin
WHERE rn = 1;