using CairoMakie

# Specify vector of x values.
x = -3:0.1:3
# Specify corresponding y values.
y = x.^3
# Plot the x,y points as a blue line.
f = lines(x, y, color = :skyblue)
# Save plot to image file.
save("3-3.png", f)