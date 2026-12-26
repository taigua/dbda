library(tidyverse)

# 3.2 A SIMPLE EXAMPLE OF R IN ACTION
2 + 3

x <- seq(from = -2, to = 2, by = 0.1)
y <- x^2

ggplot(mapping = aes(x = x, y = y)) +
  geom_line()


# 3.3 BASIC COMMANDS AND OPERATORS IN R
## 3.3.2. Arithmetic and logical operators
1 + 2 * 3^2
(1 + 2) * 3^2
(1 + 2 * 3)^2
((1 + 2) * 3)^2

!TRUE
TRUE & FALSE
TRUE | FALSE
TRUE | TRUE & FALSE
(TRUE | FALSE) & FALSE

## 3.3.3. Assignment, relational operators, and tests of equality
x <- 2
x <- x + 1
x

x <- 2
x
x == 2

x != 3
x < 3
x > 3

x <- 0.5 - 0.3
y <- 0.3 - 0.1
x == y
all.equal(x, y)


# 3.4. VARIABLE TYPES
## 3.4.1 Vector
c(1, 2, 3) * c(7, 6, 5)
2 * c(1, 2, 3)
2 + c(1, 2, 3)

2 + 3:6
(2 + 3):6
1:3^2
(1:3)^2

seq(from = 0, to = 3, by = 0.5)
seq(from = 0, to = 3, by = 0.5001)
seq(from = 0, by = 0.5, length.out = 7)
seq(from = 0, to = 3, length.out = 7)
seq(to = 3, by = 0.5, length.out = 7)

ABC <- c("A", "B", "C")
rep(ABC, 2)
rep(ABC, times = 2)
rep(ABC, times = c(4, 2, 1))
rep(ABC, each = 2)
rep(ABC, each = 2, length.out = 10)
rep(ABC, each = 2, times = 3)
rep(ABC, each = 2, times = c(1, 2, 3, 1, 2, 3))
rep(rep(ABC, each = 2), times = c(1, 2, 3, 1, 2, 3))

x <- c(2.718, 3.14, 1.414, 47405)
names(x) <- c("e", "pi", "sqrt2", "zipcode")

x[c(2, 4)]
x[c(-1, -3)]
x[c(FALSE, TRUE, FALSE, TRUE)]
x[c("pi", "zipcode")]

## 3.4.2 Factor
x <- c("high", "medium", "low", "high", "medium")
xf <- factor(x)
xf
as.numeric(xf)

xfo <- factor(x, levels = c("low", "medium", "high"), ordered = TRUE)
xfo
as.numeric(xfo)

x <- c("high", "medium", "low", "high", "medium")
xf <- factor(x)
xf

xf <- factor(xf, levels = c("low", "medium", "high"), ordered = TRUE)
xf

xfol <- factor(x,
  levels = c("low", "medium", "high"), ordered = TRUE,
  labels = c("Bottom SES", "Middle SES", "Top SES")
)
xfol

## 3.4 Matrix and array
matrix(1:6, ncol = 3)
matrix(1:6, nrow = 2)
matrix(1:6, nrow = 2, byrow = TRUE)
matrix(1:6,
  nrow = 2,
  dimnames = list(
    TheRowDimName = c("Row1Name", "Row2Name"),
    TheColDimName = c("Col1Name", "Col2Name", "Col3Name")
  )
)
x <- matrix(1:6,
  nrow = 2,
  dimnames = list(
    TheRowDimName = c("Row1Name", "Row2Name"),
    TheColDimName = c("Col1Name", "Col2Name", "Col3Name")
  )
)
x[2, 3]
x["Row2Name", "Col3Name"]
x[2, 1:3]
x[2, ]
x[, 3]
x[2, ]
x[, 2]
x[2]

a <- array(
  1:24,
  dim = c(3, 4, 2),
  dimnames = list(
    RowDimName = c("R1", "R2", "R3"),
    ColDimName = c("C1", "C2", "C3", "C4"),
    LayDimName = c("L1", "L2")
  )
)
a["R3", , "L2"]
a["R3", "C4", ]

## 3.4.4 List and data frame
MyList <- list(a = 1:3, b = matrix(1:6, nrow = 2), c = "Hello, world.")
MyList
MyList$a
MyList$a[2]
MyList[[1]]
MyList[[1]][2]
MyList[1]
MyList[1][2]

d <- tibble(Integers = 1:3, NumberNames = c("one", "two", "three"))
d$NumberNames
d[[2]]
d[2]
d[, 2]
d[2, ]


# 3.5 LOADING AND SAVING DATA
## 3.5.1 The read_csv and read_table functions
HGNdf <- read_csv("../data/HGN.csv")
HGNdf |>
  mutate(
    Hair = factor(Hair, levels = c("red", "blond", "brown", "black"))
  ) ->
HGNdf
HGNdf$Hair
as.numeric(HGNdf$Hair)
HGNdf$Name
HGNdf$Group

## 3.5.3 Saving data from R
write_csv(HGNdf, "HGN.csv")
save(HGNdf, file = "HGN.Rdata")
load("HGN.Rdata")
objects()

# 3.6 SOME UTILITY FUNCTIONS
x <- c(rep(1, 100), rep(2, 200), rep(3, 300))
summary(x)

xf <- factor(x)
summary(xf)

HGNdf |>
  group_by(Gender, Hair) |>
  summarise(x = median(Number))

HGNdf |>
  group_by(Gender, Hair) |>
  summarise(Number = median(Number))

HGNdf |> 
  count(Gender, Hair)


# 3.7 PROGRAMMING IN R
## 3.7.3 Programming a function
asqplusb <- function(a, b = 1) {
  c <- a^2 + b
  return(c)
}

asqplusb(a=3, b=2)
asqplusb(b=2, a=3)
asqplusb(3, 2)
asqplusb(2, 3)
asqplusb(a = 2)
# asqplusb(b = 1)
asqplusb(2)

## 3.7.4 Conditions and loops
x <- 3
if (x <= 3) {
  show("small")
} else {
  show("big")
}

for (countDown in 5:1) {
  show(countDown)
}

for (note in c("do", "re", "mi")) {
  show(note)
}

