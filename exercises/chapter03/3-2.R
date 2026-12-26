library(tidyverse)

ggplot(mapping = aes(x = 1:4, y = c(1, 3, 2, 3))) +
  geom_line() +
  geom_point()
ggsave("temp.png")
