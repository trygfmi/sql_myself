-- 他のテーブルと結合してからそのテーブルの値によって出力する値を変えた値を使用してデータを更新
update article_list as al
inner join test2 as test on al.title = test.title
set
	is_ubuntu = CASE
        when ubuntu = "○/○" then 1
        else 0
    end,
    is_macos = CASE
        when macos = "○/○" then 1
        else 0
    end,
    is_wsl2 = CASE
        when wsl2 = "○/○" then 1
        else 0
    end,
    is_msys2 = CASE
        when `MSYS2 MINGW64` = "○/○" then 1
        else 0
    end,
    is_git_clone = CASE
        when `git clone` = "○" then 1
        else 0
    end
where al.is_ubuntu is null