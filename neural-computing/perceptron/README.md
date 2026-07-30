# Binary perceptron

A minimal binary perceptron using labels `-1` and `1`. The bias is represented
by appending `-1` to every input vector, matching the original course exercise.

## Run

From MATLAB or GNU Octave, change to this directory and run:

```matlab
demo
```

The demo trains on the AND truth table and asserts that all four predictions
are correct. No toolbox or external dataset is required.

## API

```matlab
[weights, epochs] = perceptron_train(features, labels, learning_rate, max_epochs)
labels = perceptron_predict(features, weights)
```

`features` is an `n`-by-`d` numeric matrix. `labels` must be an `n`-element
vector containing only `-1` and `1`.

## Limitations

The algorithm converges only for linearly separable data. Training is
deterministic and visits samples in their input order. This implementation is
intended to demonstrate the update rule, not to optimize large datasets.
