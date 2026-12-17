---
number: 92
slug: chart-choropleth
title: "The Lay of the Land"
format: chart
detective: "Wilbert Wright"
author: "Simon Munzert"
difficulty: 3
topics: [Data visualization, Agriculture, Maps]
fallacies: [Area bias, Modifiable areal unit problem]
summary: "In the Ledger's chart of the week, most of Harland has gone organic."
---

# The Lay of the Land

## Chart of the week

Five years ago, the Progress Alliance promised that a quarter of Harland's farmland would be farmed organically by 2030. Ahead of the budget debate, the Ministry of Agriculture published a map showing how far each of the country's 115 districts has come. The *Ledger* ran the map as its "Chart of the Week" under the Ministry's headline, accompanied by the following description: "Harland is going organic. Across large parts of the country, organic farming has become the norm." Wilbert Wright is not so sure about the conclusion. What do you think?

![Chart of the week: Harland goes organic](chart-choropleth.png)

## The interrogation

1. What does the color of a district tell you? And what does it not tell you?

2. What is your estimate of the overall share of Harland's farmland that is farmed organically?

3. What's wrong with the map? And how would you fix it?

## Answers

1. The color reports which share of a district's farmland is farmed organically, sorted into three groups. The darkest color marks districts that have met the target of 25%. The color does not say how much farmland a district has. It also does not say how far above the target a dark district is, or where in the district the organic farms are.

2. The map invites a high estimate. Dark districts cover well over half of the country, so a quarter or more seems a safe guess. The true share might be much lower. The map cannot tell you this, for two reasons. Dark green only means "a quarter or more", so most farmland in a dark district may still be farmed conventionally. And many of the dark districts could not have a lot of farmland (think forest, moor, mountains) and few farms. 

3. The map is correct, but it has two problems. First, it gives every district as much weight as it has land, when each district should count as much as it has farmland. Second, it reduces each district to a single color from three coarse groups, which hides how different the districts within a group are, and how different the places within a large district are. One fix is to consider a cartogram instead of a choropleth map that makes the areas proportional to the concept that matters---here, that would be farmland, not land. Another solution would be to drop the map and show how much farmland lies in districts below and above the target, for instance with a bar chart. That is more boring and loses information about spatial patterns, but would be more useful to assess the overall message.

## What went wrong

A map that colors regions by a value gives every region as much color as it has land. That is rarely what the question is about. According to Lisa Charlotte Muth, "on some maps this means that large regions where only a few people live take up a lot of space on the screen." Here the same happens with farmland instead of people. A district's area and its farmland are two different things: a large upland district may hold less farmland than a much smaller one on good soil.

The second problem is the district itself. A district is an administrative unit, and its borders were not drawn with farming in mind. Coloring it in one shade suggests that it looks the same everywhere, which is least true for the largest districts, the ones that dominate the map. Draw the borders differently, or split the large districts into smaller ones, and the same farms would produce a different map. Geographers call this the modifiable areal unit problem. Sorting the shares into three groups adds to it, since a district just above the target gets the same color as one far beyond it.

## Background

The best-known examples of the first problem are maps of United States presidential elections that color each county by the winning party. Most counties are rural, large, and thinly populated, so such maps are covered almost entirely in the color of the party that wins the countryside. In April 2017, President Donald Trump handed Reuters journalists a county map of the 2016 election during an interview in the Oval Office. By Alberto Cairo's estimate, about four fifths of its surface were red, although Trump's opponent had won more votes nationwide. In October 2019, Trump posted a similar map with the caption "Try to impeach this." The data scientist Karim Douïeb answered with an animation in which every county shrinks to a circle sized by its population, which became known under the line "Land doesn't vote, people do."

The problem is not limited to elections. Disease maps face it as well: in a review of cancer atlases, Kobakian and colleagues note that on a conventional map, sparsely populated rural areas are emphasized while inner-city communities, where most people live, are very small.

The term "modifiable areal unit problem" goes back to the geographer Stan Openshaw, who showed that the same data can produce very different statistical results depending on how the areas are drawn and how large they are. Note that that's not merely a problem of display but has implications for statistics with those data.

## Sources

- Cairo, A. (2019). *How Charts Lie: Getting Smarter about Visual Information.* W. W. Norton.
- Douïeb, K. (2019). Try to impeach this? Challenge accepted! *Observable.* https://observablehq.com/@karimdouieb/try-to-impeach-this-challenge-accepted
- Kobakian, S., Cook, D., & Roberts, J. (2020). Mapping cancer: the potential of cartograms and alternative map displays. *Annals of Cancer Epidemiology*, 4, 9. https://doi.org/10.21037/ace-19-31
- Lybrand, H., & Dale, D. (2019, October 1). Fact checking Trump's "Impeach this" map. *CNN.* https://www.cnn.com/2019/10/01/politics/trump-impeach-this-map-fact-check
- Muth, L. C. (2018). What to consider when creating choropleth maps. *Datawrapper Blog.* https://www.datawrapper.de/blog/choroplethmaps
- Openshaw, S. (1984). *The Modifiable Areal Unit Problem.* Concepts and Techniques in Modern Geography 38. Geo Books.
- Wilke, C. O. (2019). *Fundamentals of Data Visualization.* O'Reilly. Chapter 15, "Visualizing geospatial data." https://clauswilke.com/dataviz/geospatial-data.html
