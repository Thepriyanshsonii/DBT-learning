-- Run later (Incremental topic): the 2015 ratings "arrive" (283,886 rows).
-- Run it once only.
INSERT INTO workspace.ml_raw.ratings
SELECT *, current_timestamp() AS _loaded_at
FROM workspace.ml_raw.ratings_landing
WHERE `timestamp` >= unix_timestamp('2015-01-01 00:00:00');
