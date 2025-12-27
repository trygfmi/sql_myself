SELECT * FROM `wp_term_relationships` as tr
inner join wp_posts as p on p.ID = tr.object_id
where tr.term_taxonomy_id = 3083