# Probability warm-ups (weeks 2 and 3)

The first 20 minutes of each session from 2.1 to 3.3 go to one probability result. This doesn't add time. Simulate it in R for 10 minutes, then prove it on paper for 10, then write its one-line summary in notes.md. If a proof stalls for 10 minutes, read a solution, close it, and write the proof from memory the next morning. Week 1 has no warm-ups: get SQL and R done first.

| Session | Simulate in R (10 min) | Prove on paper (10 min) |
|---|---|---|
| 2.1 Inference essentials | Treat insurance.csv as the population. Draw 2,000 samples of 50 people, take each sample's mean charges and plot a histogram. Charges are skewed, but the means come out close to bell-shaped. | For independent draws, E[X̄] = μ and Var(X̄) = σ²/n. |
| 2.2 Linear regression I | Make fake data with y = 3 + 2x + noise, fit lm() and check you get back about 3 and 2. Add more noise and repeat. | Minimise Σ(yᵢ − a − bxᵢ)² with partial derivatives to get b = Sxy / Sxx and a = ȳ − b·x̄. |
| 2.3 Categorical and interaction | Fit charges ~ smoker and compare the slope to the gap between smokers' and non-smokers' mean charges. | With one 0/1 predictor, the slope is ȳ₁ − ȳ₀ and the intercept is ȳ₀. |
| 2.4 Diagnostics and validation | On charges, compute the mean squared error of guessing one constant c, for every c on a grid. Plot it and find the minimum. | E[(Y − c)²] is smallest at c = E[Y]. |
| 3.1 Logistic regression I | On the bank data's y, compute the log-likelihood for p from 0.01 to 0.99, plot it, and compare the peak to the observed yes rate. | The maximum likelihood estimate of a Bernoulli p is the sample proportion. |
| 3.2 Evaluation | Draw 10,000 random (yes, no) pairs from your test set, count how often the yes scores higher, and compare that to the AUC R reports. | If scores don't depend on the outcome, AUC is 0.5. Argue it by symmetry. |
| 3.3 GLMs, final write-up | Fit glm(y ~ housing, family = binomial). Compare exp() of the slope to the odds ratio from table(housing, y). They should match exactly. | In a logistic model, odds(x + 1) / odds(x) = e^β. |

Two warm-ups moved to Term 2's proof of the week when Week 2 was merged: the variance of a difference in means (the two-sample standard error) and residuals summing to zero, along with the leave-one-out influence loop.

**When you're stuck:** your [STAT 231 course notes](https://drive.google.com/file/d/1oTHEUgp7PDUL3pocBG9n5zRrpqBZFLj2/view) and [formula sheet](https://drive.google.com/file/d/1U7Xwlt2mE_n_NwRyYataDd8oGOb_8a2f/view) are in your Drive. Use them as backup, not as the starting point.

---
[← All lessons](README.md)
