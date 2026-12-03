n = int(input("Введите N: "))
a = []
for i in range(n):
    a.append(float(input("A[" + str(i + 1) + "] = ")))

imax = 0
imin = 0
for i in range(n):
    if a[i] > a[imax]:
        imax = i
    if a[i] < a[imin]:
        imin = i

start = min(imax, imin)
end = max(imax, imin)

s = 0
for i in range(start + 1, end):
    if a[i] < 0:
        s += a[i]

print("Максимальный элемент:", a[imax])
print("Минимальный элемент:", a[imin])
print("Сумма отрицательных элементов между ними:", s)
