"""用姓名和分数组成的字典统计成绩，60 分及格。"""

scores = {"小林": 92, "小周": 60, "小吴": 59, "小许": 85, "小陈": 92}

if not scores:
    print("暂无成绩。")
else:
    points = scores.values()
    highest = max(points)
    average = sum(points) / len(scores)

    passed_count = 0
    for score in points:
        if score >= 60:
            passed_count += 1

    print(f"最高分：{highest}")
    print(f"平均分：{average:.2f}")
    print(f"及格人数：{passed_count}")
