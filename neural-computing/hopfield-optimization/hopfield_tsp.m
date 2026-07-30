function [state, converged, sweeps] = hopfield_tsp(distances, initial_state, constraint_weight, max_sweeps)
%HOPFIELD_TSP Search for a tour encoding with asynchronous Hopfield updates.
% Rows represent cities and columns represent positions in the tour.

    n = size(distances, 1);
    if ndims(distances) ~= 2 || size(distances, 2) ~= n || n < 2
        error('distances must be a square matrix with at least two cities');
    end
    if any(~isfinite(distances(:))) || any(distances(:) < 0)
        error('distances must contain finite, nonnegative values');
    end
    if max(max(abs(distances - distances.'))) > 1e-12
        error('distances must be symmetric');
    end
    if ndims(initial_state) ~= 2 || ~isequal(size(initial_state), [n, n]) ...
            || any(initial_state(:) ~= 0 & initial_state(:) ~= 1)
        error('initial_state must be an n-by-n binary matrix');
    end
    if ~isscalar(constraint_weight) || ~isfinite(constraint_weight) || constraint_weight <= 0
        error('constraint_weight must be positive');
    end
    if ~isscalar(max_sweeps) || ~isfinite(max_sweeps) || max_sweeps < 1 ...
            || max_sweeps ~= floor(max_sweeps)
        error('max_sweeps must be a positive integer');
    end

    weights = zeros(n, n, n, n);
    threshold = -2 * constraint_weight;

    for city = 1:n
        for position = 1:n
            weights(city, position, :, position) = -2 * constraint_weight;
            weights(city, position, city, :) = -2 * constraint_weight;

            previous = mod(position - 2, n) + 1;
            following = mod(position, n) + 1;
            for other = 1:n
                if city ~= other
                    weights(city, position, other, previous) = -distances(city, other);
                    weights(city, position, other, following) = -distances(city, other);
                end
            end
            weights(city, position, city, position) = 0;
        end
    end

    state = double(initial_state);
    converged = false;
    for sweeps = 1:max_sweeps
        previous_state = state;
        for city = 1:n
            for position = 1:n
                connections = reshape(weights(city, position, :, :), n, n);
                field = sum(sum(connections .* state));
                state(city, position) = double(field > threshold);
            end
        end
        if isequal(state, previous_state)
            converged = true;
            return;
        end
    end
end
