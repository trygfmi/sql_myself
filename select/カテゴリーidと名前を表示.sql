SELECT 
    term_taxonomy_id,
    name,
    slug,
    count
FROM 
    wp_terms AS t
INNER JOIN 
    wp_term_taxonomy AS tt ON t.term_id = tt.term_id
WHERE 
    tt.taxonomy = 'category'
    and slug not regexp '.*en$'
    and term_taxonomy_id != 1
    and term_taxonomy_id != 3
    and term_taxonomy_id != 3083
    and term_taxonomy_id != 3139
    and term_taxonomy_id != 9637
    and term_taxonomy_id != 13011
ORDER BY 
    t.name ASC;