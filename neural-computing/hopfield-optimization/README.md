# Hopfield optimization exercises

Two deterministic MATLAB/Octave examples derived from Ignacio Pineda's original
course implementations:

- `hopfield_tsp.m` represents cities as rows and tour positions as columns. Row
  and column inhibition encourages a permutation, while distance couplings
  favor short adjacent edges. The cleaned version closes the last-to-first edge.
- `hopfield_n_rooks.m` places nonattacking rooks through row and column
  inhibition. The source exercise was named `NtorresSec.m`; this is not an
  N-queens solver because it has no diagonal constraints.

## Run

From MATLAB or GNU Octave in this directory:

```matlab
demo_tsp
demo_n_rooks
```

Both demos start from an all-zero state and assert deterministic row/column
constraints after convergence.

The TSP demo intentionally reports both its fixed-point tour length and the
known optimum. It converges to a feasible but poor local result, making the
network's limitation visible rather than presenting convergence as optimality.

## Limitations

These are educational discrete Hopfield networks with deterministic,
asynchronous updates. Convergence means only that a full update sweep no longer
changes the state. Depending on distances, penalty size, initial state, and
update order, a fixed point may violate the one-city/one-position constraints.
Even a feasible fixed point is a local result and is not guaranteed to be the
shortest tour. This implementation must not be treated as a robust or exact TSP
solver.
