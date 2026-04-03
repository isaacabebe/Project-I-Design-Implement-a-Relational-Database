-- ============================================================
-- PatchNotes — Test Data
-- CS3200 — Isaac Abebe
-- ============================================================

-- ── Games ────────────────────────────────────────────────────
INSERT INTO Game (title, genre, developer) VALUES
    ('Apex Legends',    'Battle Royale', 'Respawn Entertainment'),
    ('League of Legends','MOBA',         'Riot Games'),
    ('Valorant',        'FPS',           'Riot Games');

-- ── Patches ──────────────────────────────────────────────────
INSERT INTO Patch (game_id, version_number, release_date, description) VALUES
    (1, '19.1',  '2024-01-09', 'Season 19 launch patch — major legend rebalance'),
    (1, '19.2',  '2024-01-23', 'Mid-season balance adjustments'),
    (2, '14.5',  '2024-03-06', 'Spring split balance patch'),
    (2, '14.6',  '2024-03-20', 'Follow-up hotfix for outlier champions'),
    (3, '8.04',  '2024-02-27', 'Episode 8 Act 1 patch'),
    (3, '8.06',  '2024-03-26', 'Agent and weapon tuning');

-- ── Characters ───────────────────────────────────────────────
INSERT INTO Character (game_id, name, role, base_health, base_damage) VALUES
    (1, 'Wraith',   'Skirmisher',  100, 0),
    (1, 'Gibraltar', 'Defender',   125, 0),
    (1, 'Lifeline', 'Support',     100, 0),
    (2, 'Jinx',     'Marksman',    550, 52),
    (2, 'Thresh',   'Support',     570, 48),
    (2, 'Yasuo',    'Fighter',     580, 60),
    (3, 'Jett',     'Duelist',     100, 0),
    (3, 'Sage',     'Sentinel',    100, 0);

-- ── Weapons ──────────────────────────────────────────────────
INSERT INTO Weapon (game_id, name, weapon_type, base_damage, base_speed) VALUES
    (1, 'R-301',    'Rifle',    14, 1.85),
    (1, 'Wingman',  'Pistol',   45, 2.1),
    (1, 'Peacekeeper', 'Shotgun', 110, 1.4),
    (3, 'Vandal',   'Rifle',    40, 1.0),
    (3, 'Phantom',  'Rifle',    39, 1.0),
    (3, 'Operator', 'Sniper',   255, 0.75);

-- ── PatchCharacter ───────────────────────────────────────────
INSERT INTO PatchCharacter (patch_id, character_id) VALUES
    (1, 1), (1, 2), (1, 3),   -- Apex 19.1 touches Wraith, Gibraltar, Lifeline
    (2, 1), (2, 2),            -- Apex 19.2 follow-up on Wraith and Gibraltar
    (3, 4), (3, 5),            -- LoL 14.5 touches Jinx, Thresh
    (4, 6),                    -- LoL 14.6 hotfix on Yasuo
    (5, 7), (5, 8),            -- Val 8.04 touches Jett, Sage
    (6, 7);                    -- Val 8.06 follow-up on Jett

-- ── PatchWeapon ──────────────────────────────────────────────
INSERT INTO PatchWeapon (patch_id, weapon_id) VALUES
    (1, 1), (1, 2),    -- Apex 19.1: R-301, Wingman
    (2, 3),            -- Apex 19.2: Peacekeeper
    (5, 4), (5, 5),    -- Val 8.04: Vandal, Phantom
    (6, 6);            -- Val 8.06: Operator

-- ── StatChanges ──────────────────────────────────────────────
INSERT INTO StatChange (patch_id, entity_type, entity_id, attribute_name, old_value, new_value) VALUES
    -- Apex 19.1
    (1, 'character', 2, 'base_health', 125, 100),   -- Gibraltar health nerf
    (1, 'character', 3, 'base_health', 100, 110),   -- Lifeline health buff
    (1, 'weapon',    1, 'base_damage', 14,  13),    -- R-301 damage nerf
    (1, 'weapon',    2, 'base_damage', 45,  40),    -- Wingman damage nerf
    -- Apex 19.2
    (2, 'character', 1, 'base_health', 100, 95),    -- Wraith health nerf
    (2, 'character', 2, 'base_health', 100, 105),   -- Gibraltar partial revert
    (2, 'weapon',    3, 'base_damage', 110, 105),   -- Peacekeeper nerf
    -- LoL 14.5
    (3, 'character', 4, 'base_damage', 52,  55),    -- Jinx damage buff
    (3, 'character', 5, 'base_health', 570, 560),   -- Thresh health nerf
    -- LoL 14.6
    (4, 'character', 6, 'base_damage', 60,  57),    -- Yasuo damage nerf
    -- Valorant 8.04
    (5, 'character', 7, 'base_damage', 0,   0),     -- Jett ability tuning (placeholder)
    (5, 'weapon',    4, 'base_damage', 40,  38),    -- Vandal damage nerf
    (5, 'weapon',    5, 'base_damage', 39,  38),    -- Phantom damage nerf
    -- Valorant 8.06
    (6, 'character', 7, 'base_damage', 0,   0),     -- Jett re-tuned
    (6, 'weapon',    6, 'base_damage', 255, 230);   -- Operator major nerf

-- ── Users ────────────────────────────────────────────────────
INSERT INTO User (username, email, created_at) VALUES
    ('isaac_a',     'isaac@example.com',   '2024-01-01'),
    ('patchgod99',  'patch@example.com',   '2024-01-10'),
    ('meta_watcher','meta@example.com',    '2024-02-01'),
    ('nerfplease',  'nerf@example.com',    '2024-02-15'),
    ('rankclimber', 'rank@example.com',    '2024-03-01');

-- ── MetaRatings ──────────────────────────────────────────────
INSERT INTO MetaRating (patch_id, user_id, entity_type, entity_id, score, comment) VALUES
    (1, 1, 'character', 2, 4,  'Gibraltar still too strong even after nerf'),
    (1, 2, 'character', 1, 8,  'Wraith untouched, still S-tier'),
    (1, 3, 'weapon',    1, 6,  'R-301 nerf hurts but still viable'),
    (1, 4, 'weapon',    2, 5,  'Wingman not worth it at 40 damage'),
    (2, 1, 'character', 1, 6,  'Wraith nerf was needed'),
    (2, 2, 'character', 2, 7,  'Gibraltar partial revert makes him playable again'),
    (3, 3, 'character', 4, 9,  'Jinx buff is massive, instant S tier'),
    (3, 5, 'character', 5, 5,  'Thresh health nerf hurts lane phase'),
    (4, 1, 'character', 6, 6,  'Yasuo nerf long overdue'),
    (5, 2, 'weapon',    4, 4,  'Vandal feels weak now'),
    (5, 3, 'weapon',    5, 7,  'Phantom now better than Vandal'),
    (6, 4, 'weapon',    6, 3,  'Operator nerf destroyed the weapon');
