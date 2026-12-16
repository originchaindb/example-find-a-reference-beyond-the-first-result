-- Find a reference beyond the first result
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.leaves (id TEXT PRIMARY KEY, shape TEXT, season TEXT);

INSERT INTO unishop.leaves VALUES ('A', 'Round', 'Spring'), ('B', 'Long', 'Summer'), ('C', 'Round', 'Autumn');

SELECT id, shape
FROM unishop.leaves
ORDER BY id;

SELECT id, season
FROM unishop.leaves
WHERE shape = 'Round'
ORDER BY id;
