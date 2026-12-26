# Model 6 from the report. Run from the project root.
w <- read.csv("data/ontario_wages.csv")
stopifnot(nrow(w) == 3987, all(complete.cases(w)), all(w$wages > 0))
w$E <- w$education - mean(w$education)
w$A <- w$age - mean(w$age)
w$M <- as.integer(w$sex == "Male")
fit <- lm(log(wages) ~ E + A + M + I(E^2) + I(A^2) + E:M + A:M, data = w)
print(summary(fit)$adj.r.squared)
print(anova(fit, update(fit, . ~ . + language)))
print(100 * expm1(c(coef(fit)["M"], confint(fit)["M", ])))

# Same example as the report: age 40, 16 years of schooling.
profiles <- data.frame(E = 16 - mean(w$education), A = 40 - mean(w$age), M = 0:1)
for (type in c("confidence", "prediction"))
  print(exp(predict(fit, profiles, interval = type)))

ink <- "#142E45"
cols <- c("#006F70", "#A34416")
png("figures/wages.png", width = 1800, height = 840, res = 160,
    bg = "#F7F9FB", type = "cairo")
par(mfrow = c(1, 2), mar = c(3.7, 3.4, 4.6, 1.2), family = "sans",
    fg = ink, col.axis = ink, las = 1, xaxs = "i", yaxs = "i")
panel <- function(x, school, title, subtitle, ticks) {
  plot.new()
  plot.window(range(x), c(4, 29))
  abline(h = seq(5, 25, 5), col = "#D9E2EA")
  axis(2, seq(5, 25, 5), paste0("$", seq(5, 25, 5)), tick = FALSE, mgp = c(2,.35,0))
  axis(1, ticks, tick = FALSE, mgp = c(2,.35,0))
  mtext(title, 3, line = 2.25, adj = 0, font = 2, cex = 1.2, col = ink)
  mtext(subtitle, 3, line = .8, adj = 0, col = "#455D74", cex = .92)
  mtext(if (school) "Years of education" else "Age (years)", 1, line = 2, cex = .96)
  for (i in 1:2) {
    # Zero means the sample average after centering.
    d <- data.frame(E = if (school) x - mean(w$education) else 0,
                    A = if (school) 0 else x - mean(w$age), M = i - 1)
    p <- exp(predict(fit, d, interval = "confidence"))
    polygon(c(x, rev(x)), c(p[,2], rev(p[,3])), col = adjustcolor(cols[i], .15), border = NA)
    lines(x, p[,1], col = cols[i], lwd = 4, lty = i)
  }
  legend("topleft", c("Women", "Men"), col = cols, lwd = 3.5, lty = 1:2,
         bty = "n", horiz = TRUE, text.col = ink, cex = .92)
}
panel(seq(8, 20, .1), TRUE, "Hourly wage by education", "Age held at 37.1 years", seq(8, 20, 2))
panel(seq(18, 65, .1), FALSE, "Hourly wage by age", "Education held at 13.34 years", c(18, 25, 35, 45, 55, 65))
invisible(dev.off())
