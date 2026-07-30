function labels = perceptron_predict(features, weights)
%PERCEPTRON_PREDICT Classify feature rows using trained perceptron weights.

    inputs = [features, -ones(size(features, 1), 1)];
    if size(inputs, 2) ~= numel(weights)
        error('Feature width does not match the trained weights.');
    end

    labels = sign(inputs * weights(:));
    labels(labels == 0) = 1;
end
