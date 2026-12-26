# Hourly wages in Ontario, 1994

STAC67 · Group 2 · Fall 2026

[Report (PDF)](Ontario_Wages_Report.pdf) · [R Markdown](Ontario_Wages_Analysis.Rmd) · [Data](data/ontario_wages.csv)

We used data on 3,987 workers in Ontario to see how hourly pay varied with education, age, sex and primary language.

When we compared workers of the same age, the wage gap between men and women was smaller among workers with more years of schooling. When we held schooling fixed and compared age groups, the gap was wider among older workers.

![Fitted hourly pay by years of schooling and age for women and men in Ontario](figures/wages.png)

The shaded bands show 95% confidence intervals for the fitted geometric mean wage. Each panel holds the other variable at its sample average.

At those averages (age 37.1 and 13.34 years of schooling), the model estimated **$13.74 an hour for women and $17.15 for men**, a difference of 24.83%. The data cover a single year, so the age curves tell us how different age groups compared in 1994. They can't tell us how much someone's pay changed over their career.

## An example from the report

For a 40-year-old with 16 years of schooling, how close could we get to predicting their pay?

| Group | Fitted hourly pay | 95% confidence interval for the geometric mean | 95% prediction interval for one worker |
|---|---:|---:|---:|
| Women | $16.83 | $16.41–$17.27 | $7.80–$36.32 |
| Men | $20.41 | $19.90–$20.93 | $9.46–$44.02 |

For women, the confidence interval spans less than a dollar an hour. The prediction interval for one worker spans more than $28. We knew each worker's age and schooling, but we didn't know their occupation, work experience or whether they worked full time.

## Model

We fitted a regression to log hourly wages. Adding age squared made the biggest improvement over the initial model. We also included schooling squared and allowed the age and schooling slopes to differ by sex. Primary language added little to the fit (partial F-test, p = 0.7436). The final model had an adjusted R² of 0.3938.

## Running the analysis

From the project root, run `Rscript figures/wages.R` to redraw the [figure](figures/wages.png) and print the estimates. The [plotting script](figures/wages.R) uses base R.

To knit a separate copy of the report in RStudio, run the following from the same directory. The PDF requires LaTeX.

```r
# Skip this line if the packages are already installed.
install.packages(c("rmarkdown", "knitr", "ggplot2", "MASS", "dplyr", "gridExtra", "car"))

rmarkdown::render("Ontario_Wages_Analysis.Rmd",
                  output_file = "local-report.pdf")
```
