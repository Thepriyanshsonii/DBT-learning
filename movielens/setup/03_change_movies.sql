-- Run after the first snapshot (Snapshot topic): the content team edits the catalog.
UPDATE dbt-learning-m.ml_raw.movies
SET genres = concat(genres, '|IMAX'), _loaded_at = current_timestamp()
WHERE movieId = 1;
