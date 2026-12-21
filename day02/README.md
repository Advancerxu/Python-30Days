# D2 · 读懂 Python 的输入、计算和输出

先猜再运行。如果用户输入 `70`，下面两行分别打印什么？

```python
text = input("输入体重（千克）：")
print(text * 2)
print(float(text) * 2)
```


🟨 **重点**　第一行输出 `7070`，第二行输出 `140.0`。**`input()` 读到的是字符串，乘以整数会重复字符串。** 要做数值运算，先用 `float()` 转换。




## 对照脚本读语法

| 类型 | 表达式 | 结果或含义 |
| --- | --- | --- |
| `int` 整数 | `2` | `height_m ** 2` 中的指数 |
| `float` 浮点数 | `float("1.75")` | 可以参与计算的 `1.75` |
| `str` 字符串 | `" F ".strip()` | 去掉首尾空白，得到 `"F"` |
| `bool` 布尔值 | `"F" == "C"` | `False`，程序会走另一条分支 |

- 变量名用小写字母和下划线分词。用 `height_m` 和 `weight_kg` 标明单位，读公式时就能核对输入。
- `=` 给变量赋值，`==` 比较两边是否相等。`or` 连接两个判断，只要有一个成立，就进入对应分支。
- `**` 表示乘方，`/` 做除法。计算 BMI 要先平方身高。华氏转摄氏要先用括号算 `temperature - 32`。
- `print(f"BMI = {bmi:.2f}")` 会把结果显示成两位小数，变量 `bmi` 仍保留原来的值。
- 先读计算公式，再看错误处理。`float("abc")` 会触发 `ValueError`，由 `except` 接住。转换成功才执行 `else`。`isfinite()` 用来排除无穷大和非数值 NaN。

## 运行与自测

在 PowerShell 进入 `python-30-days` 目录，分别运行两个命令。每个输入按一次回车。

```powershell
python day02/bmi.py
python day02/temperature.py
```

| 脚本t | 按顺序输入 | 初稿预期 |
| --- | --- | --- |
| BMI | `1.75`、`70` | `BMI = 22.86` |
| BMI | `0`、`70` | 提示身高和体重必须大于 0 |
| BMI | `abc` | 提示输入数字 |
| 温度 | `C`、`0` | `0 °C = 32.00 °F` |
| 温度 | `F`、`212` | `212 °F = 100.00 °C` |
| 温度 | `F`、`-40` | `-40 °F = -40.00 °C` |
| 温度 | `K` | 提示温标无效 |

## 给 AI 挑错

下面的代码想把华氏度换成摄氏度。先用 `32` 手算一次，再分别找出会算错的地方、看不懂的命名和可以更新的写法。

```python
Temp1 = float(input("华氏度："))
x = Temp1 - 32 * 5 / 9
print("摄氏度：%.2f" % x)
```

<details>
<summary>做完再展开核对</summary>

1. **计算顺序**。乘除先算，输入 `32` 得到 `14.22`，但冰点应为 `0.00`。补上括号才能先减去 32。
2. **命名**。`Temp1` 和 `x` 都看不出单位。改用 `fahrenheit` 和 `celsius`，方便检查换算方向。
3. **输出**。`%` 格式化仍然有效。这次练习用 f-string，把变量和精度写在一起。只改输出格式，结果依旧会算错。

```python
fahrenheit = float(input("华氏度："))
celsius = (fahrenheit - 32) * 5 / 9
print(f"摄氏度：{celsius:.2f}")
```

再试试 `212`。若只用一个输入验证代码，某些错误公式也可能碰巧算对。

</details>

## 亲手改两处逻辑

1. 让 BMI 脚本接收厘米。保留公式中的米，想想应在哪一步换算。同步更新输入提示和报错示例。输入 `175`、`70` 应得到 `22.86`。
2. 让温度脚本接受小写温标。试着在判断前统一字母大小写。输入带空格的 ` f `、`32` 应得到 `0.00 °C`，输入 `K` 仍应提示无效。

每完成一项，先跑对应的测试，再检查准备提交的代码。下面的命令从仓库根目录运行。

```powershell
git add day02/bmi.py
git diff --cached
git commit -m "D2 让 BMI 计算器接收厘米并换算为米"

git add day02/temperature.py
git diff --cached
git commit -m "D2 让温度换算支持小写温标"

git log --oneline -2
```

## 菜鸟教程选读

按需查阅 [变量与基本数据类型](https://www.runoob.com/python3/python3-data-type.html)、[运算符](https://www.runoob.com/python3/python3-basic-operators.html)、[字符串与 f-string](https://www.runoob.com/python3/python3-string.html) 和 [输入与输出](https://www.runoob.com/python3/python3-inputoutput.html)。
