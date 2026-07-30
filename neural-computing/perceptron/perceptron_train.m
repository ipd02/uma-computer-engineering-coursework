function [weights, epochs] = perceptron_train(features, labels, learning_rate, max_epochs)
%PERCEPTRON_TRAIN Train a binary linear classifier with a bias term.

    if nargin < 3
        learning_rate = 0.5;
    end
    if nargin < 4
        max_epochs = 100;
    end

    if ~isscalar(learning_rate) || ~isfinite(learning_rate) || learning_rate <= 0
        error('learning_rate must be a positive finite scalar.');
    end
    if ~isscalar(max_epochs) || ~isfinite(max_epochs) || max_epochs < 1 ...
            || max_epochs ~= floor(max_epochs)
        error('max_epochs must be a positive integer.');
    end

    labels = labels(:);
    if size(features, 1) ~= numel(labels)
        error('The number of feature rows must match the number of labels.');
    end
    if any(labels ~= -1 & labels ~= 1)
        error('Labels must contain only -1 and 1.');
    end

    inputs = [features, -ones(size(features, 1), 1)];
    weights = zeros(size(inputs, 2), 1);

    for epochs = 1:max_epochs
        mistakes = 0;
        for row = 1:size(inputs, 1)
            prediction = sign(inputs(row, :) * weights);
            if prediction == 0
                prediction = 1;
            end

            if prediction ~= labels(row)
                weights = weights + learning_rate * ...
                    (labels(row) - prediction) * inputs(row, :)';
                mistakes = mistakes + 1;
            end
        end

        if mistakes == 0
            return;
        end
    end
end
