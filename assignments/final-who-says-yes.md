# Final project: Who says yes? (due Dec 21)

**Question:** Which clients are most likely to open a term deposit, and who should the bank call first?

- [ ] A modeling table built in DuckDB SQL: cleaned labels, age bands, flags
- [ ] Drop `duration`. It's only known once the call ends, so it leaks the outcome.
- [ ] Logistic regression in R, with an odds-ratio table and confidence intervals
- [ ] A held-out test set: confusion matrix at your chosen threshold, plus ROC AUC
- [ ] A gains table: the share of all yeses you'd catch by calling the top 10%, 20% and 30% of scores
- [ ] A recommendation a campaign manager could act on, plus limitations
- [ ] The six-part README, pushed to GitHub
- [ ] Final exam, closed book, 90 minutes: 5 SQL problems (30 min); fit and interpret a logistic regression on the IBM Telco churn data (40 min); three written concept questions (20 min)

**Interview defense:** Why drop duration? What does an odds ratio of 1.8 mean for a client with a successful previous contact? Why not just maximize accuracy when only about 12% say yes?

Tick boxes here as you finish them (`- [x]`) and commit. That is your progress tracker.
