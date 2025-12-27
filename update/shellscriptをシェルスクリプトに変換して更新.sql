update article_list
set title = replace(title, "shellscript", "シェルスクリプト")
where title regexp ".*shellscript.*"