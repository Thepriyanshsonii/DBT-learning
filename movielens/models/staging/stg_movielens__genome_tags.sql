select
    tagId as tag_id,
    tag   as genome_tag
from {{ source('movielens', 'genome_tags') }}
