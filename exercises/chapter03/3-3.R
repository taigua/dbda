library(tidyverse)

# Specify vector of x values.
x <- seq(from = -3, to = 3, by = 0.1)
# Specify corresponding y values.
y <- x^3

# Plot the x,y points as a blue line.
ggplot(mapping = aes(x = x, y = y)) +
  geom_line(color = "skyblue")
# Save plot to image file
ggsave("3-3.png")
