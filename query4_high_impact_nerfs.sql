-- ============================================================
-- Query 4: High-Impact Nerfs on Weapons With Low Meta Scores
-- CS3200 — Isaac Abebe
-- ============================================================
-- Purpose: Find weapons that were nerfed (damage reduced by more than 5%)
-- AND received a meta rating of 5 or below from at least one user.
-- Satisfies: complex search criterion (multiple expressions with logical connectors)
--
-- Example output:
-- game_title | weapon_name | patch_version | old_dmg | new_dmg | pct_change | min_meta_score
-- Valorant   | Vandal      | 8.04          | 40      | 38      | -5.0%      | 4
-- Valorant   | Operator    | 8.06          | 255     | 230     | -9.8%      | 3
-- ============================================================

SELECT
    g.title         AS game_title,
    w.name          AS weapon_name,
    p.version_number AS patch_version,
    sc.old_value    AS old_damage,
    sc.new_value    AS new_damage,
    ROUND((sc.new_value - sc.old_value) / sc.old_value * 100, 1) AS pct_change,
    MIN(mr.score)   AS lowest_meta_score
FROM StatChange sc
JOIN Patch  p  ON sc.patch_id  = p.patch_id
JOIN Game   g  ON p.game_id    = g.game_id
JOIN Weapon w  ON sc.entity_id = w.weapon_id
JOIN MetaRating mr ON mr.patch_id   = p.patch_id
                   AND mr.entity_id   = w.weapon_id
                   AND mr.entity_type = 'weapon'
WHERE sc.entity_type = 'weapon'
  AND sc.attribute_name = 'base_damage'
  AND sc.new_value < sc.old_value
  AND (sc.old_value - sc.new_value) / sc.old_value > 0.03   -- more than 3% damage reduction
  AND mr.score <= 5                                           -- at least one low meta rating
GROUP BY sc.statchange_id, g.title, w.name, p.version_number
ORDER BY pct_change ASC;
