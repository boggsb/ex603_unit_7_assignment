-- Run Report A first. Reuse its covering index with a backward scan.
-- No additional index is needed; equal timestamps have unspecified tie order.
SELECT p.played_at, s.title
FROM plays p
JOIN songs s ON s.song_id = p.track_id
WHERE p.user_id = 1
ORDER BY p.played_at DESC
LIMIT 50;
