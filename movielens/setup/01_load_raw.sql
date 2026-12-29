-- Run in the Databricks SQL editor, one statement at a time.
CREATE SCHEMA IF NOT EXISTS workspace.ml_raw;
CREATE VOLUME IF NOT EXISTS workspace.ml_raw.landing;
-- Now upload the CSV files: Catalog > workspace > ml_raw > landing > Upload to this volume

CREATE OR REPLACE TABLE workspace.ml_raw.movies AS
SELECT movieId, title, genres, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/ml_raw/landing/movies.csv',
  format => 'csv', header => true, escape => '"',
  schema => 'movieId BIGINT, title STRING, genres STRING');

-- Full file. We release it to dbt in two parts to practise incremental loading.
CREATE OR REPLACE TABLE workspace.ml_raw.ratings_landing AS
SELECT * FROM read_files('/Volumes/workspace/ml_raw/landing/ratings.csv',
  format => 'csv', header => true,
  schema => 'userId BIGINT, movieId BIGINT, rating DOUBLE, `timestamp` BIGINT');

-- "History": everything before 2015 (19,716,377 rows)
CREATE OR REPLACE TABLE workspace.ml_raw.ratings AS
SELECT *, current_timestamp() AS _loaded_at
FROM workspace.ml_raw.ratings_landing
WHERE `timestamp` < unix_timestamp('2015-01-01 00:00:00');

CREATE OR REPLACE TABLE workspace.ml_raw.tags AS
SELECT *, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/ml_raw/landing/tags.csv',
  format => 'csv', header => true, escape => '"',
  schema => 'userId BIGINT, movieId BIGINT, tag STRING, `timestamp` BIGINT');

CREATE OR REPLACE TABLE workspace.ml_raw.links AS
SELECT *, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/ml_raw/landing/links.csv',
  format => 'csv', header => true,
  schema => 'movieId BIGINT, imdbId STRING, tmdbId BIGINT');

CREATE OR REPLACE TABLE workspace.ml_raw.genome_scores AS
SELECT *, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/ml_raw/landing/genome-scores.csv',
  format => 'csv', header => true,
  schema => 'movieId BIGINT, tagId BIGINT, relevance DOUBLE');

CREATE OR REPLACE TABLE workspace.ml_raw.genome_tags AS
SELECT *, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/ml_raw/landing/genome-tags.csv',
  format => 'csv', header => true, escape => '"',
  schema => 'tagId BIGINT, tag STRING');
