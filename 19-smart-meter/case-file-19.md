---
number: 19
slug: smart-meter
title: "The Smart Meter Intervention"
detective: "Wilbert Wright"
author: "Dylan Thurgood"
difficulty: 3
topics: [Energy]
fallacies: [Ignoring clustering]
summary: "An energy-saving app looks convincing in a large randomised trial, but when standard errors are clustered the picture changes."
---

# The Smart Meter Intervention

## The crime scene

Ravenport's residents have been complaining about their electricity bills for months. The city owns dozens of apartment buildings, and its energy office is looking for a cheaper alternative to replacing old heating systems. An energy company called WattWise has an idea: a phone app that shows residents how much electricity they used yesterday, compares it with other households and sends reminders to use less.

The city agreed to test it. Researchers recruited 2,400 households living in 24 apartment buildings. Twelve buildings were picked at random to receive WattWise, along with information sessions and posters in the lobby. The remaining twelve buildings carried on using their usual digital meter displays. The researchers recorded electricity use for 30 days before the new system starts and for 30 days afterwards. Every household had a working smart meter, so the researchers had a complete set of readings.

The company presents its results to the city council. Electricity use fell more in the WattWise buildings than in the other buildings. According to the company's analysis, the difference was around 3.5 percentage points. The report calls the result *statistically significant*, with a p-value below 0.001. Its main slide points out that the experiment collected **144,000 meter readings**. Several councillors are impressed. Surely that is enough data? 

There are indeed good reasons to take the study seriously. The buildings were assigned at random, electricity use came directly from meters rather than surveys, and the two groups were observed on the same dates. The researchers included all participating homes in their analysis, whether or not residents actually opened the app. Before the experiment, average electricity use was similar in both groups. Still, Wilbert Wright wants to see more detailed data.

## Exhibit 1: The company's results

*Average change in daily electricity use compared with the previous month.*

| Group | Households | Average change |
| --- | ---: | ---: |
| Usual meter display | 1,200 | −0.59% |
| WattWise offered | 1,200 | −4.04% |

The company compared the percentage change in electricity use in the two groups, accounting for how much electricity households used before the trial. 

## Exhibit 2: How the experiment was run

| Study detail | Record |
| --- | --- |
| Apartment buildings enrolled | 24 |
| Buildings offered WattWise | 12 |
| Participating homes per building | 100 |
| Total households | 2,400 |
| Days measured before / after rollout | 30 / 30 |
| Recorded daily meter readings | 144,000 |
| Homes without usable follow-up meter data | 0 |

The city used a lottery to decide which buildings received WattWise. Everyone in the same building received the same offer. Residents in the other buildings were not invited to use the app during the trial.


## The interrogation

1. Were the buildings allocated to the two groups at random?

2. Was electricity use measured in the same way, over the same dates, in both groups?

3. Do we know whether every household offered WattWise actually used the app?

4. Can we tell from the reported averages whether electricity use changed by similar amounts in every building?

5. Could a repair or heating problem affect several flats in the same building at once?

6. Was each of the 2,400 households assigned to WattWise separately?

7. Do 144,000 readings mean that the researchers made 144,000 independent treatment comparisons?

8. Can we tell from the information provided whether the company's statistical analysis accounted for similarities between households living in the same building?

9. If a different analysis no longer finds a statistically significant effect, does that show WattWise saved no electricity?

10. Can the council already conclude that rolling out WattWise will reduce residents' electricity bills?

## Answers

1. **Yes.** The city randomly assigned twelve buildings to WattWise and twelve to the comparison group. This is a real strength of the study.

2. **Yes.** Both groups had automatic meter readings for the same 30 days before and after the rollout. This makes the comparison more reliable than asking residents how much they think they saved.

3. **No.** We know who was offered the app, but not how often each household used it. The study therefore tells us about the effect of *offering the whole WattWise package*, rather than the effect of regularly using the app itself.

4. **No.** Exhibit 1 only shows the average change for each group. We don't know whether most buildings experienced similar savings or whether a few buildings account for much of the difference. We would need results for the individual buildings to find out.

5. **Yes.** Flats in one building may share heating equipment, management decisions or repairs. A change affecting the whole building could make many households' electricity use rise or fall together.

6. **No.** The lottery assigned *buildings*, not individual homes. Each of the 100 homes in a building received the same assignment.

7. **No.** The 144,000 readings come from repeated measurements of 2,400 homes in 24 buildings. Many readings improve our picture of electricity use, but they are not 144,000 separate tests of the intervention.

8. **No.** The company reports a statistically significant result, but we are not told exactly how it calculated the uncertainty around its estimate. This matters because households in the same building may be affected by the same conditions. We would need to check whether the analysis took these similarities into account before trusting the reported p-value.

9. **No.** The estimated difference is still about **3.46 percentage points** in favour of WattWise. What changes is how certain we can be. With the building-level adjustment, the p-value is about **0.18**. The data are compatible both with a worthwhile saving and with little or no benefit.

10. **No.** The trial measured electricity use, not bills. The result is also less certain than the company's report suggests, and a citywide rollout could differ from the original trial. The council would need better evidence on likely savings and costs.

## What went wrong

The company has probably not got the *average saving* wrong. The problem is how certain it claims to be about that saving.

WattWise was assigned to **24 buildings**, not to 2,400 homes individually. Homes in the same building may respond in similar ways because they share heating systems, repairs and other conditions. When Wright examines the company's calculations more closely, he discovers that they do not properly account for similarities between households living in the same building. This makes the reported result appear much more certain than it really is.

Using the same data and the same estimated saving, but allowing for similarities between homes in the same building actually gives a very different result:

| Analysis | Estimated difference | Standard error | p-value |
| --- | ---: | ---: | ---: |
| Company's household-level calculation | −3.46 percentage points | 0.37 | < 0.001 |
| Calculation allowing for building-level grouping | −3.46 percentage points | 2.53 | 0.18 |

**The estimated saving is unchanged. The confidence in it is not.** With only 24 buildings, even the second calculation is approximate.

It would be wrong to say that WattWise has been proved useless. The trial suggests a possible benefit, but the evidence is not strong enough to say confidently how much energy the programme saves. More buildings would help settle the question.

## Background

A large number of observations does not always mean that a study has a lot of independent information. This can make a real difference to research findings.

Lee and Thompson (2005) demonstrated this by re-examining a medical trial involving 2,094 patients. The trial compared video consultations with ordinary hospital appointments. Initially, 52% of patients in the video-consultation group were offered another appointment, compared with 41% in the usual-care group. The result was statistically significant (odds ratio 1.52, 95% confidence interval 1.27–1.82).

However, patients were treated by different hospital consultants, who varied in their decisions and in how they responded to video consultations. When the researchers allowed both the general tendency to offer follow-up appointments and the effect of video consultations to vary between consultants, the result became much less certain (odds ratio 1.36, 95% confidence interval 0.85–2.13). The difference was no longer statistically significant.

The situation is not identical to the WattWise experiment, though. In the medical trial, patients were assigned individually, and the researchers used a statistical model that allowed the treatment effect to differ between consultants. In Ravenport, entire buildings were assigned to the intervention. However, both examples show why it matters to consider whether observations within the same group are related. Ignoring these relationships can make research findings appear more convincing than they really are.

## Sources

- Lee, K. J., & Thompson, S. G. (2005). Clustering by health professional in individually randomised trials. BMJ, 330(7483), 142–144. https://doi.org/10.1136/bmj.330.7483.142