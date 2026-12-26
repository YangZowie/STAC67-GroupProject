# Hourly wages in Ontario, 1994

**STAC67 · Fall 2026 · Group 2** &nbsp; | &nbsp; [Full report (PDF)](Ontario_Wages_2_project.pdf) · [R Markdown](Ontario_Wages_2_project.Rmd) · [Data](ontario_wages.csv)

How did the hourly wage gap between men and women vary with schooling and age? Across **3,987 Ontario workers**, the fitted gap narrowed with more schooling and widened with age. At the sample averages of 37.1 years of age and 13.34 years of education, the model estimated **24.83% higher hourly wages for men** (95% confidence interval 21.82%–27.91%).

![Fitted hourly wages rise more steeply with schooling for women. At average schooling, wages peak around age 47 for women and 51 for men.](figures/wages.png)

*Lines show estimated geometric mean hourly wages in 1994 Canadian dollars. Shading shows pointwise 95% confidence intervals. Each panel holds the other variable at its sample mean.*

## What the curves show

- **Schooling.** At age 37.1, the fitted wage curves draw closer as education increases. The estimated percentage gain associated with another year of schooling is larger for women.
- **Age.** At 13.34 years of schooling, fitted wages peak around age 47 for women and 51 for men. The survey compares people of different ages in a single year, so these curves cannot trace individual careers.

## How precise is a wage estimate?

Consider workers aged 40 with 16 years of schooling. The model estimates the typical wage for each group much more precisely than it predicts any one worker’s pay.

| Worker profile | Fitted hourly wage | 95% confidence interval for the geometric mean | 95% prediction interval for one worker |
|---|---:|---:|---:|
| Women | $16.83 | $16.41–$17.27 | $7.80–$36.32 |
| Men | $20.41 | $19.90–$20.93 | $9.46–$44.02 |

## Model and limitations

We fitted a multiple linear regression to log hourly wages. Quadratic terms let the slopes change with age and education. Interactions with sex let the two groups follow different curves. Adding primary language did little to improve fit (partial F-test, p = 0.7436). The final model had an **adjusted R² of 0.3938** on the log scale.

The data omit occupation, full-time or part-time status, region and work experience. These factors could account for part of the estimated gap. The estimates describe associations in Ontario in 1994 and cannot establish causes or quantify today’s wage gap.

## Reproduce the results

Run `Rscript figures/wages.R` from the repository root with base R. The [script](figures/wages.R) refits the final model, prints the estimates and intervals above, and redraws both panels.

<details>
<summary>Render the full analysis in RStudio</summary>

Run the following in R from the repository root. The HTML version uses the same source as the [submitted PDF](Ontario_Wages_2_project.pdf).

```r
install.packages(c("rmarkdown", "knitr", "ggplot2", "MASS", "dplyr", "gridExtra", "car"))
rmarkdown::render("Ontario_Wages_2_project.Rmd", output_format = "html_document")
```

</details>

[Earlier drafts and checkpoint materials](archive/)

