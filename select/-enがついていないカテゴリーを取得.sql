SELECT 
    *
FROM 
    wp_terms AS t
INNER JOIN 
    wp_term_taxonomy AS tt ON t.term_id = tt.term_id
WHERE 
    tt.taxonomy = 'category'
    and slug not regexp '.*en$'
ORDER BY 
    t.name ASC;