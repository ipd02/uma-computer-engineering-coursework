features = [0 0; 0 1; 1 0; 1 1];
expected = [-1; -1; -1; 1];

[weights, epochs] = perceptron_train(features, expected);
predicted = perceptron_predict(features, weights);

assert(isequal(predicted, expected));
fprintf('Classified the AND truth table correctly in %d epochs.\n', epochs);
