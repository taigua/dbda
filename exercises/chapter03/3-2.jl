using CairoMakie

f = scatterlines(1:4, [1, 3, 2, 4])
save("temp.png", f)
