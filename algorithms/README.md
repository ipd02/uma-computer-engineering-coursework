# Algorithms

Standalone Java versions of two Ignacio Pineda algorithm-design exercises. No
course framework or support classes are required.

## Bounded knapsack

`bounded-knapsack/BoundedKnapsack.java` uses dynamic programming over item types
and available capacity, then reconstructs the selected quantity of each item.
It supports a separate nonnegative quantity limit for every item. Its running
time is `O(n * capacity * max_limit)` in the direct formulation used by the
coursework.

```sh
cd bounded-knapsack
javac BoundedKnapsack.java
java BoundedKnapsack
```

## Sudoku

`sudoku/SudokuSolver.java` parses an 81-character board and uses deterministic
depth-first backtracking, trying cells in row-major order and values from 1 to
9. It returns the first solution and does not test uniqueness.

```sh
cd sudoku
javac SudokuSolver.java
java SudokuSolver
```

Each `main` method runs a deterministic example and throws `AssertionError` if
the expected result is not produced.
