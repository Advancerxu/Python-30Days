"""按行打印九九乘法表。"""

for row in range(1, 10):
    equations = []
    for col in range(1, row + 1):
        equations.append(f"{col}×{row}={col * row}")
    print("\t".join(equations))
