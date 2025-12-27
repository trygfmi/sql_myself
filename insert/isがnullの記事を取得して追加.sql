insert into article_list
select
ROW_NUMBER() OVER (ORDER BY null) +
(SELECT COALESCE(MAX(id), 0) FROM article_list)
AS id,
substring_index(p.post_name, "-", 1) as command,
p.post_title as title,
al.is_ubuntu AS is_ubuntu,
al.is_ubuntu as is_macos,
al.is_ubuntu as is_wsl2,
al.is_ubuntu as is_msys2,
al.is_ubuntu as is_git_clone,
concat("https://ss523971.stars.ne.jp/todo/", p.post_name) as blog_url,
p.ID as post_id
from article_list as al right join wp_posts as p on al.title = p.post_title
inner join wp_term_relationships as tr on tr.object_id = p.ID
inner join wp_term_taxonomy as tt on tt.term_taxonomy_id = tr.term_taxonomy_id
where tt.term_taxonomy_id = 3083 and al.id is null;