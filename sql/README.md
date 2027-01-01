# SQL practice

Queries I solved myself, added on the day I solved them. MySQL 8.

## How I approach a question
1. **Output:** what is one row of the answer?
2. **Tables:** where is the data, and how does it join?
3. **Filter rows:** what goes in `WHERE`?
4. **Calculate:** `GROUP BY`, or a window function?
5. **Filter again:** `HAVING`, or a CTE around a window result
6. **Select and check:** columns, NULLs, ties, duplicates

## Solved

| Date | Question | Pattern | Query |
|---|---|---|---|

## To solve

[Practice questions and sample data](practice/README.md)

## Notes

- [Why `WHERE COUNT(*) > 2` fails](notes/where-vs-having.md)

## Format of every file
```sql
-- Question: <in one or two lines>
-- Tables:   <table(columns)>
-- Pattern:  <joins, GROUP BY, window functions, ...>
-- Tripped me up: <what I got wrong first, if anything>
<my query>
```
Files are named `sql/<pattern>/<short-name>.sql`.
