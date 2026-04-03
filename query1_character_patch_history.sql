-- ============================================================
-- Query 1: Full Patch History for a Character (3-table join)
-- CS3200 — Isaac Abebe
-- ============================================================
-- Purpose: Shows every stat change made to a specific character
-- across all patches, including the game and patch version info.
-- Satisfies: join of at least three tables (Character, Patch, StatChange, Game)
--
-- Example output:
-- game_title     | character_name | version | release_date | attribute | old_val | new_val
-- Apex Legends   | Gibraltar      | 19.1    | 2024-01-09   | base_health| 125     | 100
-- Apex Legends   | Gibraltar      | 19.2    | 2024-01-23   | base_health| 100     | 105
-- ============================================================

SELECT
    g.title         AS game_title,
    c.name          AS character_name,
    p.version_number AS patch_version,
    p.release_date,
    sc.attribute_name AS stat_changed,
    sc.old_value,
    sc.new_value,
    CASE
        WHEN sc.new_value > sc.old_value THEN 'BUFF'
        WHEN sc.new_value < sc.old_value THEN 'NERF'
        ELSE 'NO CHANGE'
    END AS change_type
FROM StatChange sc
JOIN Patch p     ON sc.patch_id    = p.patch_id
JOIN Game  g     ON p.game_id      = g.game_id
JOIN Character c ON sc.entity_id   = c.character_id
WHERE sc.entity_type = 'character'
ORDER BY g.title, c.name, p.release_date;
