-- 1. Create Tables
CREATE TABLE Teams (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL
);

CREATE TABLE Matches (
    home_team_id INT NOT NULL,
    away_team_id INT NOT NULL,
    home_team_goals INT NOT NULL,
    away_team_goals INT NOT NULL
);

-- 2. Insert Data
INSERT INTO Teams (team_id, team_name) VALUES
    (1, 'Ajax'),
    (4, 'Dortmund'),
    (6, 'Arsenal');

INSERT INTO Matches (home_team_id, away_team_id, home_team_goals, away_team_goals) VALUES
    (1, 4, 0, 1),
    (1, 6, 3, 3),
    (4, 1, 5, 2),
    (6, 1, 0, 0);

select * from matches;
select * from teams;
    SELECT
        home_team_id AS team_id,
        home_team_goals AS goals_for,
        away_team_goals AS goals_against
    FROM Matches
    UNION ALL
    SELECT
        away_team_id AS team_id,
        away_team_goals AS goals_for,
        home_team_goals AS goals_against
    FROM Matches;

-- 3. League Statistics Query
WITH AllMatches AS (
    SELECT
        home_team_id AS team_id,
        home_team_goals AS goals_for,
        away_team_goals AS goals_against
    FROM Matches
    UNION ALL
    SELECT
        away_team_id AS team_id,
        away_team_goals AS goals_for,
        home_team_goals AS goals_against
    FROM Matches
)
SELECT
    t.team_name,
    COUNT(*) AS matches_played,
    SUM(CASE
        WHEN goals_for > goals_against THEN 3
        WHEN goals_for = goals_against THEN 1
        ELSE 0 END) AS points,
    SUM(goals_for) AS goal_for,
    SUM(goals_against) AS goal_against,
    SUM(goals_for - goals_against) AS goal_diff
FROM AllMatches m
JOIN Teams t ON m.team_id = t.team_id
GROUP BY t.team_name
ORDER BY points DESC, goal_diff DESC, t.team_name ASC;