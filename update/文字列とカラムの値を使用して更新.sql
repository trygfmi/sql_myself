-- article_listのtitleを「[] 実行して理解」の形に修正 
update article_list
set title = concat("[", command, "] 実行して理解 ", title)