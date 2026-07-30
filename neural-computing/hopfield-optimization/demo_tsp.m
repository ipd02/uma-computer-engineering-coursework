distances = [0, 10, 1, 1; ...
             10, 0, 1, 1; ...
             1, 1, 0, 10; ...
             1, 1, 10, 0];

[state, converged, sweeps] = hopfield_tsp(distances, zeros(4), 100, 100);

assert(converged);
assert(all(sum(state, 1) == 1));
assert(all(sum(state, 2) == 1));

[~, route] = max(state, [], 1);
tour_length = 0;
for position = 1:numel(route)
    following = mod(position, numel(route)) + 1;
    tour_length = tour_length + distances(route(position), route(following));
end

known_optimum = 4;
assert(tour_length == 22);

fprintf('Converged after %d sweeps to route:', sweeps);
fprintf(' %d', route);
fprintf(' (length %g; known optimum %g)\n', tour_length, known_optimum);
fprintf('This deterministic run demonstrates convergence to a poor local fixed point.\n');
