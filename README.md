# Music Store Sales Analysis with SQL

**Finding out what sells, where, and in what format.**

Most businesses already hold the answers to their sales questions in a database. This project shows how I use SQL to turn those records into findings a manager can act on.

## The business problem

A digital music store wants to know which products earn the most, where demand is strongest, and which formats matter. The data covers customers, invoices and a track catalogue, spread across several linked tables.

## What the data shows

| Question | Finding | What it could mean |
|---|---|---|
| Which album earned the most in the USA? | *The Office, Season 3* at $27.86, well ahead of second place at $10.89 | TV content may deserve more promotion in the US |
| Where is rock most popular? | São Paulo, Brazil (54 tracks), then Ontario (44) and California (36) | Target rock promotions by region, not just by country |
| Which format sells most? | MPEG audio, at 88% of tracks sold | Put this format first |
| Which track titles earned the most in the USA? | "Gay Witch Hunt" and "Branch Closing", tied at $3.98 | Both are episodes of *The Office*, matching the album result |

These are small numbers from a sample database, so treat them as an example of the method.

## Corrections to the original report

I re-checked this analysis in December 2026 and corrected two answers. The original album query joined the wrong columns and named a different album. The original format query counted tracks in the catalogue, not tracks sold. The findings above use the corrected queries; the original files are unchanged.

## How this applies to your business

- **Product mix:** what earns the most, and what isn't worth stocking
- **Regional demand:** where to focus marketing
- **Report checks:** confirming that the numbers you already rely on are right

## What's here

| File | Contents |
|---|---|
| [`corrected_queries.sql`](corrected_queries.sql) | The queries behind the findings above |
| `Music Database SQL Project/Report.pdf` | Original charts and findings |
| `SQL Codes.pdf`, `Query 1.txt`, `Question 1.docx` | Original queries |

To run the queries, download the free [Chinook sample database](https://github.com/lerocha/chinook-database) (SQLite version).

## About this project

Built for Udacity's Business Analytics Nanodegree, using the Chinook sample database. It is a demonstration, not client work.

## Work with me

I'm Babs (Tunde Rahman), a data analytics consultant and CBAP-certified business analyst based in Calgary, Canada.

[babsanalytics.com](https://babsanalytics.com) · [LinkedIn](https://linkedin.com/in/tundehassanrahman)
