-- 《第一章补充课》 第 1 页和第 5 页 | MySQL 8.4
-- 在 DBeaver 中打开这个文件，选择获准使用的 MySQL 连接。
-- 每次选中一条完整的 SELECT，按 Ctrl + Enter。三个查询都不建库、不改数据。
-- 查询结果可能包含服务器标识和目录。向别人提问时，请隐去这些信息。

-- 1. 屏幕上能看到 23 吗？这次计算碰过任何学生表吗？
SELECT 22 + 1 AS age, DATABASE() AS db_name;

-- 2. 在两个同时打开的编辑器里都执行一次。
-- 先比较完整的 server_id_text，再看 db_name，最后比较 session_id。
-- 同一台 MySQL 上，相同的 session_id 表示两个窗口共用同一个会话。
-- db_name 为 NULL 表示当前没有选择默认库。
SELECT @@hostname AS server_host, @@port AS server_port,
       @@server_uuid AS server_id_text, DATABASE() AS db_name,
       CONNECTION_ID() AS session_id, VERSION() AS server_version;

-- 3. 路径在运行 MySQL 的那台电脑上，可能和运行 DBeaver 的电脑不同。
SELECT @@basedir AS program_dir, @@datadir AS data_dir;
