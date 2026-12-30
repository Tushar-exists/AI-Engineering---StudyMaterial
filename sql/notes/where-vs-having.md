## Why does `WHERE COUNT(*) > 2` fail, and what do you use instead?

It fails because of the logical execution order. `WHERE` runs first and only filters out the rows we can drop. At that point nothing has been calculated yet, so we cannot use any aggregate there.

Instead we use `HAVING` for conditions on aggregates, because it comes after they are calculated in the logical order of execution.
