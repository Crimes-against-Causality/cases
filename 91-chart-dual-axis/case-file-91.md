---
number: 91
slug: chart-dual-axis
title: "The Crossing"
format: chart
detective: "Wilbert Wright"
author: "Simon Munzert"
difficulty: 2
topics: [Data visualization, Housing, Economics]
fallacies: [Double axis]
summary: "In the Ledger's chart of the week, incomes 'overtake' rents in 2020."
---

# The Crossing

## Chart of the week

Rents in Ravenport have been rising steadily over the past years. Ahead of the Assembly's debate on a rent cap, the Ravenport Property Owners' Association sent out a press release with a chart of average rents and average net incomes over the past decade, both adjusted for inflation. The Ledger ran it as its "Chart of the Week" under the Association's headline, accompanied by the following description: "Renting in Ravenport has become more expensive: between 2015 and 2024, the average monthly rent rose from about 560 to about 840 crowns. But incomes grew even faster than rents over the same period, and overtook them around 2020. Rents that were high relative to incomes in 2015 are now low relative to them." Wilbert Wright is not so sure about the conclusion. What do you think?

![Chart of the week: Incomes have overtaken rents in Ravenport](chart-dual-axis.png)

## The interrogation

1. What does each of the two vertical axes report?

2. The *Ledger*'s statement makes a number of claims. Which of them are supported by the chart, and which are not?

3. What's wrong with the chart? And how would you fix it?

## Answers

1. The left axis reports the average monthly rent, the right axis the average monthly net income. Both are measured in crowns, but the two axes cover very different ranges: the left one runs over a few hundred crowns, the right one starts well above 2,000.

2. Only the first claim is supported: the average rent did rise from about 560 to about 840 crowns. Incomes did not grow faster than rents: rents rose by half while incomes rose by about a tenth. The income line only looks steeper because its axis is stretched more. Incomes also did not "overtake" rents around 2020. They were several times as high as rents in every single year, and the crossing only exists because the two lines are drawn on different axes. And rents have not become low relative to incomes. Since rents grew much faster, the opposite is true.

3. Rents and incomes are measured in the same unit, yet the chart gives each its own axis, and the two axes are cut off at different values. The plot invites the reader to compare the lines with each other, but how steep each line looks and where the two cross follows mainly from the ranges chosen for the axes. The fix is to draw both lines on one shared axis. The income line then runs far above the rent line, and nothing crosses. An alternative is a single line showing rent as a share of income.

## What went wrong

Axes are obviously an important part of a chart. Yet where an axis starts, where it ends, and how far it is stretched are all choices of the designer. Those choses affect how large a difference or how steep a trend looks. A second vertical axis adds more degrees of freedom, including how the two scales are set against each other. As Lisa Charlotte Muth puts it, "the scales of dual axis charts are arbitrary and can therefore (deliberately) mislead readers about the relationship between the two data series."

The trouble is that such charts look like ordinary line charts, which are in principle very accessible and straightforward to interpret. Double axis line charts invite readers to compare the lines with each other: which one is higher, which one is steeper, and where they cross. With two axes, none of these comparisons means anything, because all of them can be shifted at will without touching the data. In our case, the face that both axes report the same unit makes the trap probably harder to spot because that looks like a good decision that makes the lines directly comparable. (But think about it: wouldn't rents per sqm be the more useful measure? And what about household vs. individual income?) But in such cases a chart with one joint axis if the units are the same or a single chart showing the change of both series in percent are the safer choice.

## Background

At a hearing of the United States Congress in September 2015, Representative Jason Chaffetz confronted the president of Planned Parenthood with a chart produced by the advocacy group Americans United for Life. It showed the organisation's cancer screenings falling from about 2 million in 2006 to under 1 million in 2013, and abortions rising from about 290,000 to 327,000. The two lines were drawn on separate, unlabelled scales and crossed in 2010, suggesting that abortions had overtaken screenings. On a common scale, the abortion line is nearly flat and stays far below the screenings line. The chart became a widely used example of how dual axes can manufacture a crossing.

## Sources

- Qiu, L. (2015, October 1). Chart shown at Planned Parenthood hearing is misleading and "ethically wrong". *PolitiFact.* https://politifact.com/factchecks/2015/oct/01/jason-chaffetz/chart-shown-planned-parenthood-hearing-misleading-/
- Muth, L. C. (2018). Why not to use two axes, and what to use instead. *Datawrapper Blog.* https://www.datawrapper.de/blog/dualaxis
- Wilke, C. O. (2019). *Fundamentals of Data Visualization.* O'Reilly. Chapter 3, "Coordinate systems and axes."
