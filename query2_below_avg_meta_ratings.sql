-- ============================================================
-- Query 2: Characters With Below-Average Meta Ratings
-- CS3200 — Isaac Abebe
-- ============================================================
-- Purpose: Find all characters whose average meta rating score
-- is below the overall average score across all ratings.
-- Satisfies: subquery requirement
--
-- Example output:
-- character_name | avg_score | overall_avg
-- Gibraltar      | 5.5       | 6.1
-- Thresh         | 5.0       | 6.1
-- ============================================================

SELECT
    c.name              AS character_name,
    ROUND(AVG(mr.score), 2) AS avg_meta_score,
    (SELECT ROUND(AVG(score), 2) FROM MetaRating
     WHERE entity_type = 'character') AS overall_avg_score
FROM MetaRating mr
JOIN Character c ON mr.entity_id = c.character_id
WHERE mr.entity_type = 'character'
GROUP BY c.character_id, c.name
HAVING AVG(mr.score) < (
    SELECT AVG(score)
    FROM MetaRating
    WHERE entity_type = 'character'
)
ORDER BY avg_meta_score ASC;
