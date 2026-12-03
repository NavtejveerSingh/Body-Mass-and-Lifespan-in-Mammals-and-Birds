# Maximum Lifespan and body mass in mammals and birds
## Introduction
Animals differ significantly in how long they live, and body mass is one of the most widely studied factors in lifespan studies. Larger animals often live longer, although the pattern varies across groups. This project asks how maximum recorded lifespan relates to body mass in mammals and birds and whether the relationship differs between the two groups.
It is an exploratory analysis of an existing database, hence the aim is to describe the patterns rather than testing specific mechanisms.
## Methods
- Data - AnAge database of animal ageing and **Maximum longevity**(Maximum longevity is the longest recorded lifespan for each species in the AnAge database, in years.) was used (), downloaded as tab-delimited file. The file contains 4,646 species records. The variables were maximum longevity(years), Body mass (grams), class, and origin of the specimen (wild/captivity/unknown).
- Sample Selection - Mammals and birds with both long life and body mass were recorded. This results in517 species: 350 mammals and 167 birds. Amphibians(16) and reptiles(14) were excluded due to small group size relatively to establish a pattern.
- Data Preparation - All models were linear models fitted with `lm()` in R.
	- Mass only 
	- Mass, class and origin.
	- Model comparison - nested F-Test (`anova()`) comparing models 1 and 2.
	- Interaction: Mass x class Interaction models tested against model 2 to check whether the mass slope differs between classes.
	- Diagnostics: Residuals plotted against fitted values and as a normal Q-Q Plot.
- significance wass assessed at α = 0.05. Results are reported slopes on the log10 scale, and converted to fold differences where helpful.

## Results
Lifespan and body mass - Across all 517 species, the median maximum lifespan was 12.9 years, and the median bodymass was 157g. Lifespan increased with body mass in the Single-predictor model (slope = 0.152, SE = 0.010, p<$2x10^{-16}$) and raised R^2 to 0.48. The mass slope rose to 0.194 (SE= 0.009). A 10-fold increase in body mass was associated with about 1.6 times the maximum lifespan ( 95% CI roughly 1.5 to 1.6).


| **Term**                      | Estimate(log10 Scale) | SE     | p      | Multiplicative Effect |
| ----------------------------- | --------------------- | ------ | ------ | --------------------- |
| Intercept(birds, captive)     | 0.750                 | 0.042  | <0.001 | NA                    |
| log10 body mass               | 0.194                 | 0.009  | <0.001 | 1.56 per 10-fold mass |
| Mammalia (vs Aves)            | -0.211                | 0.0035 | <0.001 | 0.62                  |
| Wild(vs Aves)                 | 0.084                 | 0.037  | o.o24  | 1.21                  |
| Unknown origin (vs Captivity) | 0.080                 | 0.059  | o.173  | NA                    |

Class differences - At the same body mass, mammals had about 0.62 times the maximum lifespan of birds, so birds lived about 1.6 times longer.


Wild and Captive Specimens - Wild Specimens had slightly longer recorded maximum lifespans than captive specimens, about 1.2 times. This effect is small and borderline (p = 0.024). Unknown origin did not differ significantly from captivity (p = 0.17).

Does the Mass effect differ between Classes ? The interaction between log mass and class was not significant (F(1,511)) = 1.74, p = 0.19). The two class-specific lines in the figure 1 are therefore close to parallel, and the single shared slope in model 2 is a reasonable summary.

Model fit and diagnostics - The residual standard error was 0.22, so a typical predicted lifespan was within a factor of about 1.7 of the observed value. Residuals showed no clear curvature or funnel shape against fitted values. The Q-Q plot showed Slightly heavier tails than a normal distribution. A few species had large residuals (e.g. species 271, 276 and 389 in the data file), but they did not change the conclusions.

## Limitations
The analysis is observational hence the associations describe recorded data. Species share ancestory, so they are not independent observations, and the standard errors are probably too small. Maximum recorded lifespan depends on sample size and reporting effort, which varies widely among species. The captivity effect could reflect husbandry, selection of records or both. A phylogenetically informed model would be the next step to further test the observations.
