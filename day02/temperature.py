"""根据输入的温标，在摄氏度与华氏度之间换算。"""

from math import isfinite


unit = input("请输入原温标（C 表示摄氏度，F 表示华氏度）：").strip()
if unit not in ("C", "F"):
    print("温标无效，请输入 C 或 F。")
else:
    try:
        temperature = float(input("请输入温度数值："))
    except ValueError:
        print("请输入数字，例如 -5 或 36.5。")
    else:
        if not isfinite(temperature):
            print("温度必须是有限数值。")
        elif unit == "C":
            fahrenheit = temperature * 9 / 5 + 32
            print(f"{temperature:g} °C = {fahrenheit:.2f} °F")
        else:
            celsius = (temperature - 32) * 5 / 9
            print(f"{temperature:g} °F = {celsius:.2f} °C")
