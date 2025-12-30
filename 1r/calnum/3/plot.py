import matplotlib.pyplot as plt

xs = []
fs = []
fes = []
fcs = []

with open('points.csv', 'r') as f:
    for row in f:
        x, f, fe, fc = map(float, row.strip().split(','))
        xs.append(x)
        fs.append(f)
        fes.append(fe)
        fcs.append(fc)

plt.plot(xs, fs, label='f(x)', c='black')
plt.plot(xs, fes, label='pe(x)', c='red')
plt.plot(xs, fcs, label='pc(x)', c='blue')
plt.legend()
plt.ylim(-1, 2)

plt.show()
