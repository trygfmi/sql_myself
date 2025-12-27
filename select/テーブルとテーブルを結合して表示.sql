-- article_listのタイトルとwp_postsのタイトルを結合して全記事にarticle_listのカラムを対応づけて表示
SELECT * FROM `wp_posts` as p
inner join wp_term_relationships as tr on p.ID = tr.object_id
inner join wp_terms as t on t.term_id = tr.term_taxonomy_id
inner join wp_term_taxonomy as tt on tt.term_taxonomy_id = tr.term_taxonomy_id
left join article_list as al on al.title = p.post_title
where tt.taxonomy = "category"
and t.name != "en"
and t.name != "ja"
and t.name != "プログラム自動修正"