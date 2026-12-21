"""输入身高和体重，计算 BMI。"""

from math import isfinite


try:
    height_m = float(input("请输入身高（米）："))
    weight_kg = float(input("请输入体重（千克）："))
except ValueError:
    print("请输入数字，例如身高 1.75、体重 70。")
else:
    if not isfinite(height_m) or not isfinite(weight_kg):
        print("身高和体重必须是有限数值。")
    elif height_m <= 0 or weight_kg <= 0:
        print("身高和体重都必须大于 0。")
    else:
        bmi = weight_kg / height_m**2
        print(f"BMI = {bmi:.2f}")
