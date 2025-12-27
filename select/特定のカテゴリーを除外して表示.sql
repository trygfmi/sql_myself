-- 日本語と英語の記事でプログラム自動修正とja、enのカテゴリー名を除いた記事を全て取得
SELECT * FROM `wp_posts` as p
inner join wp_term_relationships as tr on p.ID = tr.object_id
inner join wp_terms as t on t.term_id = tr.term_taxonomy_id
inner join wp_term_taxonomy as tt on tt.term_taxonomy_id = tr.term_taxonomy_id
where tt.taxonomy = "category"
and t.name != "en"
and t.name != "ja"
and t.name != "プログラム自動修正"