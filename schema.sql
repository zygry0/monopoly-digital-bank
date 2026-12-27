-- Strictly Per-Game Isolated Database Schema (PostgreSQL / Supabase)
-- ZERO global users/profiles table. All player data exists ONLY within a game.

CREATE TABLE games (
  game_id       VARCHAR(16) PRIMARY KEY,
  name          TEXT NOT NULL,
  start_cash    INTEGER NOT NULL DEFAULT 1500,
  pass_go_amt   INTEGER NOT NULL DEFAULT 200,
  free_parking  BOOLEAN NOT NULL DEFAULT TRUE,
  pot_balance   INTEGER NOT NULL DEFAULT 0,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  status        TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'ended'))
);

CREATE TABLE game_players (
  player_id     UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  game_id       VARCHAR(16) NOT NULL REFERENCES games(game_id) ON DELETE CASCADE,
  name          TEXT NOT NULL,
  token         TEXT NOT NULL,
  color         VARCHAR(16) NOT NULL,
  balance       INTEGER NOT NULL DEFAULT 1500,
  in_jail       BOOLEAN NOT NULL DEFAULT FALSE,
  is_bankrupt   BOOLEAN NOT NULL DEFAULT FALSE,
  joined_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE game_properties (
  game_id       VARCHAR(16) NOT NULL REFERENCES games(game_id) ON DELETE CASCADE,
  property_id   TEXT NOT NULL,
  owner_id      UUID REFERENCES game_players(player_id) ON DELETE SET NULL,
  houses        SMALLINT NOT NULL DEFAULT 0 CHECK (houses BETWEEN 0 AND 5),
  is_mortgaged  BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (game_id, property_id)
);

CREATE TABLE game_transactions (
  tx_id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  game_id       VARCHAR(16) NOT NULL REFERENCES games(game_id) ON DELETE CASCADE,
  from_entity   TEXT NOT NULL, -- 'BANK', 'POT', or player_id
  to_entity     TEXT NOT NULL, -- 'BANK', 'POT', or player_id
  amount        INTEGER NOT NULL CHECK (amount > 0),
  note          TEXT,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_players_game ON game_players(game_id);
CREATE INDEX idx_tx_game_time ON game_transactions(game_id, created_at DESC);

-- Deleting a game cascades and erases ALL players, deeds & transactions:
-- DELETE FROM games WHERE game_id = 'GAME-4829';
