import java.util.Arrays;

/** Dynamic programming solver for integer bounded-knapsack instances. */
public final class BoundedKnapsack {
    public static final class Result {
        public final long value;
        public final int weight;
        public final int[] counts;

        private Result(long value, int weight, int[] counts) {
            this.value = value;
            this.weight = weight;
            this.counts = counts;
        }

        @Override
        public String toString() {
            return "Result{value=" + value + ", weight=" + weight
                    + ", counts=" + Arrays.toString(counts) + "}";
        }
    }

    private BoundedKnapsack() {}

    public static Result solve(int[] weights, int[] values, int[] limits, int capacity) {
        if (weights == null || values == null || limits == null
                || weights.length != values.length || weights.length != limits.length) {
            throw new IllegalArgumentException("item arrays must be non-null and equally sized");
        }
        if (capacity < 0) {
            throw new IllegalArgumentException("capacity must be nonnegative");
        }
        for (int i = 0; i < weights.length; i++) {
            if (weights[i] <= 0 || values[i] < 0 || limits[i] < 0) {
                throw new IllegalArgumentException("weights must be positive; values and limits nonnegative");
            }
        }

        long[][] best = new long[weights.length + 1][capacity + 1];
        int[][] selected = new int[weights.length + 1][capacity + 1];
        for (int item = 1; item <= weights.length; item++) {
            for (int available = 0; available <= capacity; available++) {
                best[item][available] = best[item - 1][available];
                int maxCount = Math.min(limits[item - 1], available / weights[item - 1]);
                for (int count = 1; count <= maxCount; count++) {
                    long candidate = best[item - 1][available - count * weights[item - 1]]
                            + (long) count * values[item - 1];
                    if (candidate > best[item][available]) {
                        best[item][available] = candidate;
                        selected[item][available] = count;
                    }
                }
            }
        }

        int[] counts = new int[weights.length];
        int remaining = capacity;
        int totalWeight = 0;
        for (int item = weights.length; item >= 1; item--) {
            counts[item - 1] = selected[item][remaining];
            totalWeight += counts[item - 1] * weights[item - 1];
            remaining -= counts[item - 1] * weights[item - 1];
        }
        return new Result(best[weights.length][capacity], totalWeight, counts);
    }

    private static void check(boolean condition, String message) {
        if (!condition) {
            throw new AssertionError(message);
        }
    }

    public static void main(String[] args) {
        Result result = solve(
                new int[] {2, 3, 4},
                new int[] {4, 5, 7},
                new int[] {3, 2, 1},
                10);
        check(result.value == 19L, "unexpected optimum value");
        check(result.weight == 10, "unexpected solution weight");
        check(Arrays.equals(result.counts, new int[] {3, 0, 1}), "unexpected item counts");
        System.out.println(result);
    }
}
