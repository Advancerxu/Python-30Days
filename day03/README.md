# D3 · 让 Python 做判断、重复操作、整理数据

**先试四行。** 打开 PowerShell，输入 `python` 并回车。看到 `>>>` 后，逐行敲下面的代码。最后再按一次回车，告诉 Python 这段代码写完了。

```python
i = 0
while i < 3:
    print(i)
    i += 1
```

`i = 0` 给变量一个起始值。每次回到 `while`，Python 都先判断 `i < 3`。条件成立就执行下面缩进的两行，先打印，再把 `i` 加 1。

| 判断时的 i | 条件成立吗 | 打印什么 | 加 1 后的 i |
| ---: | --- | ---: | ---: |
| 0 | 是 | 0 | 1 |
| 1 | 是 | 1 | 2 |
| 2 | 是 | 2 | 3 |
| 3 | 否，退出循环 | — | — |

**动手改一个数字**　让它依次打印 0、1、2、3、4。每次重试都从 `i = 0` 开始。如果程序一直打印同一个数字，按 `Ctrl+C` 停下，检查 `i += 1` 的缩进。

## 1. 看懂符号和缩进

- `=` 给变量赋值，`==` 判断两边是否相等。`>=` 表示大于或等于，`!=` 表示不等于。
- `count += 1` 等同于 `count = count + 1`。`total += score` 把这次的分数加进总分。
- `if`、`elif`、`else`、`for`、`while` 开头的语句末尾有英文冒号。属于它的代码往右缩进 4 个空格。退回原来的缩进，这一段就结束了。
- `"及格"` 是一段文字，`score` 是变量名。`#` 后面是注释。写代码时用英文标点。

```python
score = 60
if score >= 90:
    print("优秀")
elif score >= 60:
    print("及格")
else:
    print("未及格")
```

从上到下，只执行第一个条件成立的分支。都不成立时执行 `else`。把分数依次改成 `59`、`60` 和 `90` 试试。若把 `>= 60` 放在最前面，90 分就会先进入“及格”分支。

## 2. 用 for 逐个读，用 while 控制何时停

```python
words = ["你好", "", "再见", "结束", "还有一句"]
for word in words:
    if word == "":
        continue
    if word == "结束":
        break
    print(word)
```

`for` 每轮把下一个词放到 `word` 里。空字符串触发 `continue`，跳过这次打印，下一轮还能打印“再见”。遇到“结束”会触发 `break`，整个循环停下，“还有一句”也不会打印。

要用 `while` 逐个取值，先弄清位置和内容的区别。Python 从位置 0 开始计数。

```python
numbers = [4, -2, 0]
print(len(numbers))  # 3，一共有三个数
print(numbers[0])    # 4，第一个数
print(numbers[1])    # -2，第二个数
```

当 `i` 等于 3 时，已经读完了这三个数。用 `i < len(numbers)` 控制循环，就能避免访问不存在的 `numbers[3]`。

**现在可以试 [第 1 题](AI评审记录.md)。** 先补两行累加。跑通后盖住起步代码，试着自己写出停止和跳过的两个判断。

## 3. 四种常用容器

| 需要做什么 | 选哪种 | 常用写法 |
| --- | --- | --- |
| 按顺序存放多项内容 | 列表 `a = [10, 20]` | `a[0]` 取首项，`a.append(30)` 追加，`a.pop()` 取出并删除末项 |
| 按名字查找分数 | 字典 `d = {"小林": 92}` | `d["小林"]` 读取，`d["小林"] = 95` 更新，`d.items()` 给出键值对，`d.values()` 给出所有值 |
| 把一对相关数据放在一起 | 元组 `pair = ("小林", 92)` | `pair[0]` 取名字，`name, score = pair` 分别取出两项。元组里的位置不能重新赋值 |
| 记录哪些值出现过 | 集合 `s = set()` | `s.add("A")` 加入，`"A" in s` 判断是否存在，`s.discard("A")` 移除。相同的值只保留一份 |

`{}` 创建空字典，`set()` 创建空集合。名单要保留签到顺序时，用列表记录顺序。再试 [第 2、3 题](AI评审记录.md)，每题只需替换标好的 `pass`。

## 4. 运行两个练习脚本

如果还在 `>>>` 提示符下，输入 `exit()` 回到 PowerShell。在 `python-30-days` 目录运行下面两条命令。如果当前在“东华”目录，先运行 `Set-Location .\python-30-days`。

```powershell
python day03/multiplication_table.py
python day03/student_scores.py
```

### [九九乘法表](multiplication_table.py)

先单看第 3 行。外层循环取到 `row = 3`，内层的 `range(1, row + 1)` 就是 `range(1, 4)`。终点 4 不取，所以 `col` 依次是 1、2、3。

```text
1×3=3   2×3=6   3×3=9
```

- `equations = []` 给每一行准备一个空列表。`append` 每次放入一个算式。
- 在 `f"{col}×{row}={col * row}"` 中，`×` 用来显示乘号，`*` 负责计算。
- `"\t".join(equations)` 用制表符把一行算式连起来。内层循环结束后才打印整行。

### [学生成绩](student_scores.py)

字典里有 5 位学生，姓名是键，分数是值。直接遍历字典会读到名字，用 `scores.values()` 才能拿到分数。示例里姓名各不相同，实际遇到重名可用学号作键。

| 指标 | 手算核对 |
| --- | --- |
| 最高分 | `max(points)` 得到 92，两人同分也只需报一次最高分 |
| 平均分 | `sum(points) / len(scores)` 得到 388 ÷ 5，`:.2f` 显示为 77.60 |
| 及格人数 | 60 分及以上都算，只有 59 分未及格，共 4 人及格 |

把字典改成 `{}` 再运行。`if not scores` 在字典为空时成立，程序会提示“暂无成绩。”，避免对空数据求最大值或除以零。

## 5. 推导式能读懂就行

```python
points = [92, 60, 59, 85, 92]
passed = [score for score in points if score >= 60]
print(passed)
```

先读中间的 `for`，逐个取分数。再读右边的 `if`，保留及格项。最后看最左边的 `score`，它决定把什么放进新列表。结果是 `[92, 60, 85, 92]`。今天能用普通循环写清楚就够了。

## 菜鸟教程选读

对照上面的例子查阅 [条件控制](https://www.runoob.com/python3/python3-conditional-statements.html)、[循环语句](https://www.runoob.com/python3/python3-loop.html)、[列表](https://www.runoob.com/python3/python3-list.html) 和 [字典](https://www.runoob.com/python3/python3-dictionary.html)。
