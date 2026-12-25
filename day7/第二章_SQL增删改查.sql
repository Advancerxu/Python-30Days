-- 第二章 | MySQL 8.4 · 用一张成绩表练习 CRUD
-- 在 DBeaver 里选一个练习库，保持同一连接。一次选中一条完整语句，按 Ctrl + Enter。
-- 两个短横线后面是注释。每个英文分号结束一条语句。

-- 0. 接上节实验。若 db_name 为 NULL，按 Ctrl + 0 选练习库，再执行一次。
-- 如果 session_id 变了，回到这里，从头准备临时表。
SELECT DATABASE() AS db_name, CONNECTION_ID() AS session_id;

-- 1. 准备数据。只在当前会话里建临时表，断开会话后自动消失。
-- 若建表报错，请先停在这里。若要重练，可在新的练习会话中从头开始。
-- 一人一行。id 是主键，不能重复。姓名允许重复。分数是 0 到 100 的整数。
CREATE TEMPORARY TABLE lab_scores (
    id INT PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    score INT NOT NULL CHECK (score BETWEEN 0 AND 100)
) DEFAULT CHARACTER SET utf8mb4;

-- 这是一条 INSERT，下面三组值分别对应三行。
INSERT INTO lab_scores (id, name, score)
VALUES (101, '林晨', 92),
       (102, '林晨', 78),
       (103, '陈雨', 85);

-- 星号代表所有列。ORDER BY id 按学号从小到大显示。
SELECT * FROM lab_scores ORDER BY id;

-- 2. 查 | 老师说“把林晨的成绩改成 88”。先查一下，有几个林晨？
-- 结果只显示学号和分数。即使姓名没有显示，仍然可以按姓名筛选。
SELECT id, score
FROM lab_scores
WHERE name = '林晨';

-- 换个条件再查。只应该看到 102 号林晨，原成绩 78。
SELECT * FROM lab_scores WHERE id = 102;

-- 3. 改 | 已核对学号，沿用刚刚查过的条件。
UPDATE lab_scores
SET score = 88
WHERE id = 102;

-- 重新运行查询，核对两位林晨。101 仍为 92，102 变成 88。
SELECT * FROM lab_scores WHERE name = '林晨' ORDER BY id;

-- 4. 增 | 补录周宁。列名和取值按位置一一对应。
INSERT INTO lab_scores (id, name, score)
VALUES (104, '周宁', 90);

-- 此时应该有 4 行。若上一条立即执行两次，会因学号重复而报错。
SELECT * FROM lab_scores ORDER BY id;

-- 5. 删 | 发现周宁在另一个班，先确认要移除的记录。
SELECT * FROM lab_scores WHERE id = 104;

DELETE FROM lab_scores
WHERE id = 104;

-- 现在 104 查不到了。表和另外 3 行都还在。
SELECT * FROM lab_scores WHERE id = 104;
SELECT * FROM lab_scores ORDER BY id;

-- 6. 自己写 | 给所有低于 90 分的同学加 2 分。
-- 先查学号、姓名和分数。再用同一条件修改。最后查全表核对。
-- 提示：小于写成 <，在原分数上加 2 可以写成 score + 2。
-- 在下面的空白行输入你的语句。



-- 对照答案（注释不会执行，请先自己写）
-- SELECT id, name, score FROM lab_scores WHERE score < 90;
-- UPDATE lab_scores SET score = score + 2 WHERE score < 90;
-- SELECT * FROM lab_scores ORDER BY id;
-- 如果按顺序只做了一遍，最终结果应该是 101 号 92 分，102 号 90 分，103 号 87 分。
-- 思考：最后若只查 score < 90，为什么看不到 102 号了？
