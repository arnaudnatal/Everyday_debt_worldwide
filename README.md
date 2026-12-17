# How Many Indebted People Worldwide? A Global Estimate of Everyday Household Debt

**Authors:** Arnaud Natal and Isabelle Guérin  
**Year:** 2026  
**Journal:** *Review of Social Economy* (revised manuscript)  
**Corresponding author:** [arnaud.natal@ifpindia.org](mailto:arnaud.natal@ifpindia.org)

## Overview

This article provides a first global estimate of everyday indebtedness, defined as a recurrent reliance on borrowing to meet basic needs. In the absence of harmonized international data, it combines three complementary proxies: poverty rates, social protection coverage gaps, and observed borrowing patterns. The debt-based proxy yields an estimate of 33.3 per cent of the world's population (2.59 billion people). Five country case studies illustrate the mechanisms through which everyday indebtedness remains statistically under-recorded. Drawing on feminist political economy, the article examines everyday indebtedness as a structural feature of contemporary capitalism and its relationship with social reproduction.

## Main results

**Table 1. Estimates of everyday household indebtedness based on proxy indicators**

| Proxy indicator | Total | Global North | Global South |
| --- | ---: | ---: | ---: |
| **Poverty rate** | | | |
| Population covered (per cent) | 73.2 | 91.8 | 70.3 |
| Relative estimate (per cent) | 24.5 | 16.9 | 26.0 |
| Absolute estimate | 1.44 bn | 169.23 MM | 1.27 bn |
| **Not covered by social protection** | | | |
| Population covered (per cent) | 94.9 | 94.6 | 95.0 |
| Relative estimate (per cent) | 42.6 | 11.0 | 47.5 |
| Absolute estimate | 3.26 bn | 113.64 MM | 3.14 bn |
| **Informal, consumption-oriented or non-asset-accumulating debt** | | | |
| Population covered (per cent) | 96.5 | 99.8 | 96.0 |
| Relative estimate (per cent) | **33.3** | **30.5** | **33.7** |
| Absolute estimate | **2.59 bn** | **333.20 MM** | **2.25 bn** |

*Note:* Population coverage refers to the share of the population for which data are available within each geographical area. Relative estimates are expressed as percentages of the population covered by each proxy, and absolute estimates as numbers of individuals (bn = billion; MM = million). The proxies are not additive and are subject to potential sources of both underestimation and overestimation.

*Source:* Authors’ calculations.

## Data and replication files

This repository contains the data and Stata do-files used to reproduce Table 1 in the main article and Tables B1–B3 in Online Appendix B.

- [`Debtworldwide.xlsx`](Debtworldwide.xlsx): Excel workbook containing the data used for the main estimates and supplementary analyses.

Each Stata do-file reproduces a specific table:

| Stata do-file | Table | Description |
| --- | --- | --- |
| [`Debtworldwide.do`](Debtworldwide.do) | Table 1 | Main estimates of everyday household indebtedness based on the three proxy indicators, worldwide and for the Global North and Global South. |
| [`Debtworldwide_robustness_sample.do`](Debtworldwide_robustness_sample.do) | Table B1 | Robustness check using a common sample of countries for which poverty data are available. |
| [`Debtworldwide_robustness_isafl.do`](Debtworldwide_robustness_isafl.do) | Table B2 | Independent benchmark of borrowing to make ends meet based on the OECD/INFE 2023 International Survey of Adult Financial Literacy (ISAFL). |
| [`Debtworldwide_robustness_findex.do`](Debtworldwide_robustness_findex.do) | Table B3 | Comparison of estimates based exclusively on Global Findex data for 2021 and 2024. |
