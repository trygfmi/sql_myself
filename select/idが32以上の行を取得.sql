-- idが32以上の行を取得
SELECT
is_ubuntu,
is_macos,
is_wsl2,
is_msys2,
is_git_clone
FROM `article_list`
WHERE id >= 32