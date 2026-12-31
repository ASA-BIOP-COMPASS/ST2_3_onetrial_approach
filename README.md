# Statistics Toolbox: One-trial approach for accelerated approval

**Authors:** Jiangtao Gou  
**Affiliations:** Department of Mathematics and Statistics, Villanova University  
**Date:** December 30, 2026

## Overview

In this tutorial, we introduce the one-trial approach to expedite a drug
development by Chen, Anderson, Mehrotra, Rubin and Tse (2018). The
one-trial approach uses a single randomized controlled oncology trial to
support accelerated approval and then verify clinical benefit. An early
analysis assesses a surrogate or intermediate clinical endpoint, such as
response rate, that is reasonably likely to predict clinical benefit.
Continued follow-up in the same trial evaluates a long term endpoint,
such as progression free survival or overall survival. If clinical
benefit is verified, the results can fulfill the postmarketing
confirmatory requirement and support traditional approval (FDA, 2023).

## Methods

In traditional clinical trial development, as shown in Figure~1, a
candidate drug needs to exhibit a predetermined threshold of efficacy in
earlier phases of development before moving into the large-scale
confirmatory phase 3 study. Upon the successful completion of a phase 3
clinical trial, a pharmaceutical company can submit a regulatory
application to the FDA seeking approval for the commercial marketing of
the investigational drug.

![Alt text for accessibility](figures/accelerated_a.png) *Figure 1:
Traditional approval*

Accelerated approval is a pathway to expedite the approval process for
drugs. As shown in Figure~2, this pathway allows for earlier approval of
drugs and brings drugs to market based on surrogate endpoints or
intermediate clinical endpoints that are reasonably likely to predict
clinical benefit, rather than waiting for direct evidence of clinical
benefit from phase 3 trials. Note that although accelerated approval
allows for drug approval based on a surrogate endpoint, FDA requires the
sponsor to complete a separate confirmatory trial for full approval.

![Alt text for accessibility](figures/accelerated_b.png) *Figure 2:
Accelerated approval and full approval*

One-trial approach enables sponsors to transition from a small
exploratory trial into a large confirmatory study, contingent upon the
interim analysis demonstrating compelling evidence of a robust
therapeutic effect. Conversely, if the interim results are not
impressive, it permits sponsors to revert to a standard phase 2 study.

![Alt text for accessibility](figures/accelerated_c.png) *Figure 3:
Accelerated approval with expansion to full approval*

Chen, Anderson, Mehrotra, Rubin and Tse (2018) proposed a one-trial
approach and showed how the interim objective response rate determines
whether the trial completes Phase 2 with progression-free survival as
the final endpoint or expands seamlessly to Phase 3 with overall
survival as the final endpoint. Meanwhile, the results from the Phase 2
trial may be used to decide whether a separate Phase 3 trial is worth
starting.

![Alt text for accessibility](figures/chen2018.png) *Figure 4: Chen,
Anderson, Mehrotra, Rubin and Tse (2018)*

Chen and Sun (2023) proposed another one-trial approach where the
interim assessment uses the response rate test and the predicted chance
of final survival success to determine whether to consider accelerated
approval. In this one-trial approach, both branches proceed to the same
final survival analysis for regular approval.

![Alt text for accessibility](figures/chen2023.png) *Figure 5: Chen and
Sun (2023)*

Xi and Gou (2025) and Zhang and Gou (2027)’s one-trial approach includes
three branches: seek accelerated approval, continue for regular approval
only, or stop early for futility. Both continuing branches lead to the
final regular approval test at the full $\alpha$ level. This one-trial
approach is shown in Figure~6, where $c_s$ is the success threshold,
$c_f$ is the futility threshold.

![Alt text for accessibility](figures/xigou.png) *Figure 6: Xi and Gou
(2025), Zhang and Gou (2027)*

## Implementation in R

``` r
source("R/Rfun_futility_threshold.R")
```

The supplied `futility_threshold()` function computes the interim
futility cutoff $c_f$ for the success-and-futility design of Xi and Gou
(2025) and Zhang and Gou (2027). You supply the target significance
level, the early success cutoff, and the correlation between the early
and final test statistics.

Load `mvtnorm` if needed.

``` r
result <- futility_threshold(
  sig = 0.025,                 # Overall one-sided alpha and final test level
  csb = 0.0125,                # Early success cutoff c_s
  tau = 0.10,                  # Correlation between the two test statistics
  cfbinterval = c(0.20, 0.80)  # Search interval for the futility cutoff
)
round(unlist(result), digits = 8)
```

| Output | Result | Interpretation |
|:--:|:--:|:--:|
| `exact_cfb` | 0.42890685 | Futility cutoff obtained by numerically solving the calibration equation |
| `approx_cfb` | 0.42882782 | Closed-form approximation to the cutoff |
| `exact_err` | 0.02500000 | Global-null Type I error at the numerical cutoff |
| `approx_err` | 0.02499799 | Global-null Type I error at the approximate cutoff |

Use `result`\$exact_cfb\` at full precision for the decision. For this
example, the futility cutoff is about **0.4289**.

| Interim result | Decision |
|:--:|:--:|
| $p_x\le 0.0125$ | May seek accelerated approval and continue to the final test. |
| $0.0125< p_x \leq 0.4289$ | Continue for regular approval only. |
| $p_x > 0.4289$ | Stop the trial early for futility. |

Both continuing paths test the final endpoint at the full one-sided
level of 0.025.

## Summary

This tutorial presents three one-trial approaches for accelerated
approval, including Chen, Anderson, Mehrotra, Rubin and Tse (2018), Chen
and Sun (2023), Xi and Gou (2025) and Zhang and Gou (2027). The designs
reviewed in this tutorial use interim evidence to guide decisions about
trial expansion, accelerated approval, and early stopping for futility.
In the success-and-futility design, both continuing paths lead to the
same final test for regular approval at the full prespecified
significance level.

## References

Chen, C., Anderson, K., Mehrotra, D. V., Rubin, E. H., & Tse, A. (2018).
A 2-in-1 adaptive phase 2/3 design for expedited oncology drug
development. Contemporary Clinical Trials, 64, 238-242.

Chen, C., & Sun, L. (2023). Framing the statistical criteria for
accelerated approval of oncology drugs: A pathway for front runners.
Contemporary Clinical Trials, 132, 107295.

U.S. Food and Drug Administration (2023). Clinical trial considerations
to support accelerated approval of oncology therapeutics: Guidance for
industry (Draft guidance).

Xi, D., & Gou, J. (2025). Success and futility criteria for accelerated
approval of oncology drugs. Pharmaceutical Statistics, 24(2), e70004.

Zhang, F., & Gou, J. (2027). Design considerations for bridging
accelerated and regular approval pathways through success and futility
criteria in a one-trial approach. Statistics in Medicine, 46(1-2),
e70873.

## Citation

Jiangtao Gou (2026). “Statistics Toolbox: One-trial approach for
accelerated approval.” ASA Biopharmaceutical Section Scientific Working
Group COMPASS Subteam 2 Phase 3 Clinical Development.
(<https://github.com/ASA-BIOP-COMPASS/ST2_3_onetrial_approach>)

## License

GNU General Public License v3.0
