-- 変数をテーブル名や列名に使用することはできない
-- set @sample_table = "test2";

SELECT
title,
repository_name,
ubuntu,
CASE
	when ubuntu = "○/○" then 1
	else 0
end as test_ubuntu,
macos,
CASE
	when macos = "○/○" then 1
	else 0
end as test_macos,
wsl2,
CASE
	when wsl2 = "○/○" then 1
	else 0
end as test_wsl2,
`MSYS2 MINGW64`,
CASE
	when `MSYS2 MINGW64` = "○/○" then 1
	else 0
end as test_msys2,
`git clone`,
CASE
	when `git clone` = "○" then 1
	else 0
end as test_git_clone
-- FROM @sample_table
FROM `test2`
