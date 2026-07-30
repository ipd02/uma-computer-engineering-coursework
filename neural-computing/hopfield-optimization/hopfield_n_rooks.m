function [state, converged, sweeps] = hopfield_n_rooks(n, initial_state, max_sweeps)
%HOPFIELD_N_ROOKS Find a nonattacking-rook encoding with Hopfield updates.

    if ~isscalar(n) || ~isfinite(n) || n < 1 || n ~= floor(n)
        error('n must be a positive integer');
    end
    if ndims(initial_state) ~= 2 || ~isequal(size(initial_state), [n, n]) ...
            || any(initial_state(:) ~= 0 & initial_state(:) ~= 1)
        error('initial_state must be an n-by-n binary matrix');
    end
    if ~isscalar(max_sweeps) || ~isfinite(max_sweeps) || max_sweeps < 1 ...
            || max_sweeps ~= floor(max_sweeps)
        error('max_sweeps must be a positive integer');
    end

    weights = zeros(n, n, n, n);
    for row = 1:n
        for column = 1:n
            weights(row, column, :, column) = -2;
            weights(row, column, row, :) = -2;
            weights(row, column, row, column) = 0;
        end
    end

    state = double(initial_state);
    converged = false;
    for sweeps = 1:max_sweeps
        previous_state = state;
        for row = 1:n
            for column = 1:n
                connections = reshape(weights(row, column, :, :), n, n);
                field = sum(sum(connections .* state));
                state(row, column) = double(field > -1);
            end
        end
        if isequal(state, previous_state)
            converged = true;
            return;
        end
    end
end
