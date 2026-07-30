n = 8;
[state, converged, sweeps] = hopfield_n_rooks(n, zeros(n), 20);

assert(converged);
assert(all(sum(state, 1) == 1));
assert(all(sum(state, 2) == 1));
assert(sum(state(:)) == n);

fprintf('Converged after %d sweeps.\n', sweeps);
disp(state);
