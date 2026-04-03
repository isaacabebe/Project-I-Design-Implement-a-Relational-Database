-- ============================================================
-- Query 3: Games With More Than 3 Stat Changes Per Patch (AVG)
-- CS3200 — Isaac Abebe
-- ============================================================
-- Purpose: Find games where patches are particularly impactful,
-- measured by having an average of more than 2 stat changes per patch.
-- Satisfies: GROUP BY with HAVING clause
--
-- Example output:
-- game_title    | total_patches | total_stat_changes | avg_changes_per_patch
-- Apex Legends  | 2             | 7                  | 3.5
-- ============================================================

SELECT
    g.title                             AS game_title,
    COUNT(DISTINCT p.patch_id)          AS total_patches,
    COUNT(sc.statchange_id)             AS total_stat_changes,
    ROUND(COUNT(sc.statchange_id) * 1.0 /
          COUNT(DISTINCT p.patch_id), 2) AS avg_changes_per_patch
FROM Game g
JOIN Patch     p  ON g.game_id  = p.game_id
JOIN StatChange sc ON p.patch_id = sc.patch_id
GROUP BY g.game_id, g.title
HAVING avg_changes_per_patch > 2
ORDER BY avg_changes_per_patch DESC;
