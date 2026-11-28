-- Date-leading access supports Report B across all listeners.
CREATE INDEX IF NOT EXISTS idx_plays_played_at ON plays (played_at);

-- Listener equality then date range/order supports A and C; INCLUDE covers track_id.
CREATE INDEX IF NOT EXISTS idx_plays_user_played_at ON plays (user_id, played_at) INCLUDE (track_id);

