-- ============================================================
-- PatchNotes: Video Game Patch & Meta Evolution Tracker
-- CS3200 — Isaac Abebe
-- Table Definitions (SQLite3)
-- ============================================================

-- Drop tables in reverse dependency order (clean re-run)
DROP TABLE IF EXISTS MetaRating;
DROP TABLE IF EXISTS StatChange;
DROP TABLE IF EXISTS PatchWeapon;
DROP TABLE IF EXISTS PatchCharacter;
DROP TABLE IF EXISTS Weapon;
DROP TABLE IF EXISTS Character;
DROP TABLE IF EXISTS Patch;
DROP TABLE IF EXISTS Game;
DROP TABLE IF EXISTS User;

-- ── Game ─────────────────────────────────────────────────────
-- Represents a video game title that receives patches over time
CREATE TABLE Game (
    game_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    title       TEXT    NOT NULL UNIQUE,
    genre       TEXT    NOT NULL,   -- e.g., 'Battle Royale', 'MOBA', 'FPS'
    developer   TEXT    NOT NULL
);

-- ── Patch ────────────────────────────────────────────────────
-- A versioned update released for a game
CREATE TABLE Patch (
    patch_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    game_id         INTEGER NOT NULL,
    version_number  TEXT    NOT NULL,   -- e.g., '14.5', '2024.01'
    release_date    TEXT    NOT NULL,   -- stored as 'YYYY-MM-DD'
    description     TEXT,
    FOREIGN KEY (game_id) REFERENCES Game(game_id),
    UNIQUE (game_id, version_number)    -- no duplicate versions per game
);

-- ── Character ────────────────────────────────────────────────
-- A playable character or hero within a specific game
CREATE TABLE Character (
    character_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    game_id         INTEGER NOT NULL,
    name            TEXT    NOT NULL,
    role            TEXT,               -- e.g., 'Tank', 'Support', 'DPS'
    base_health     REAL,
    base_damage     REAL,
    FOREIGN KEY (game_id) REFERENCES Game(game_id),
    UNIQUE (game_id, name)
);

-- ── Weapon ───────────────────────────────────────────────────
-- An equippable weapon or item within a specific game
CREATE TABLE Weapon (
    weapon_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    game_id         INTEGER NOT NULL,
    name            TEXT    NOT NULL,
    weapon_type     TEXT,               -- e.g., 'Rifle', 'Shotgun', 'Melee'
    base_damage     REAL,
    base_speed      REAL,
    FOREIGN KEY (game_id) REFERENCES Game(game_id),
    UNIQUE (game_id, name)
);

-- ── PatchCharacter ───────────────────────────────────────────
-- Association table resolving the M:N between Patch and Character
CREATE TABLE PatchCharacter (
    patch_id        INTEGER NOT NULL,
    character_id    INTEGER NOT NULL,
    PRIMARY KEY (patch_id, character_id),
    FOREIGN KEY (patch_id)     REFERENCES Patch(patch_id),
    FOREIGN KEY (character_id) REFERENCES Character(character_id)
);

-- ── PatchWeapon ──────────────────────────────────────────────
-- Association table resolving the M:N between Patch and Weapon
CREATE TABLE PatchWeapon (
    patch_id    INTEGER NOT NULL,
    weapon_id   INTEGER NOT NULL,
    PRIMARY KEY (patch_id, weapon_id),
    FOREIGN KEY (patch_id)  REFERENCES Patch(patch_id),
    FOREIGN KEY (weapon_id) REFERENCES Weapon(weapon_id)
);

-- ── StatChange ───────────────────────────────────────────────
-- Records a specific stat modification made in a patch
-- entity_type distinguishes whether it's a character or weapon change
CREATE TABLE StatChange (
    statchange_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    patch_id        INTEGER NOT NULL,
    entity_type     TEXT    NOT NULL CHECK (entity_type IN ('character', 'weapon')),
    entity_id       INTEGER NOT NULL,   -- references Character or Weapon depending on entity_type
    attribute_name  TEXT    NOT NULL,   -- e.g., 'health', 'damage', 'speed'
    old_value       REAL    NOT NULL,
    new_value       REAL    NOT NULL,
    FOREIGN KEY (patch_id) REFERENCES Patch(patch_id)
);

-- ── User ─────────────────────────────────────────────────────
-- A registered user who submits meta ratings
CREATE TABLE User (
    user_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    username    TEXT    NOT NULL UNIQUE,
    email       TEXT    NOT NULL UNIQUE,
    created_at  TEXT    NOT NULL DEFAULT (date('now'))
);

-- ── MetaRating ───────────────────────────────────────────────
-- A user's rating of a character/weapon's competitive viability in a given patch
CREATE TABLE MetaRating (
    rating_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    patch_id    INTEGER NOT NULL,
    user_id     INTEGER NOT NULL,
    entity_type TEXT    NOT NULL CHECK (entity_type IN ('character', 'weapon')),
    entity_id   INTEGER NOT NULL,
    score       INTEGER NOT NULL CHECK (score BETWEEN 1 AND 10),
    comment     TEXT,
    FOREIGN KEY (patch_id) REFERENCES Patch(patch_id),
    FOREIGN KEY (user_id)  REFERENCES User(user_id),
    -- one rating per user per entity per patch
    UNIQUE (patch_id, user_id, entity_type, entity_id)
);
