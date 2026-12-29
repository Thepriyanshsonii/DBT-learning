from pyspark.sql import functions as F

def model(dbt, session):
    dbt.config(materialized="table",
               submission_method="serverless_cluster")

    ratings = dbt.ref("stg_movielens__ratings")

    final_df = ratings.groupBy("movie_id")\
                   .agg(F.count("*").alias("rating_count"),
                        F.avg("rating").alias("avg_rating"))

    row_count = final_df.count()
    print(f"Row count: {row_count}")

    return final_df