/** Deterministic backtracking solver for a 9-by-9 Sudoku. */
public final class SudokuSolver {
    private static final int SIZE = 9;

    private SudokuSolver() {}

    public static int[][] parse(String puzzle) {
        if (puzzle == null || puzzle.length() != SIZE * SIZE) {
            throw new IllegalArgumentException("puzzle must contain exactly 81 characters");
        }
        int[][] board = new int[SIZE][SIZE];
        for (int index = 0; index < puzzle.length(); index++) {
            char value = puzzle.charAt(index);
            if (value == '.' || value == '0') {
                continue;
            }
            if (value < '1' || value > '9') {
                throw new IllegalArgumentException("puzzle may contain only digits, dots, or zeroes");
            }
            board[index / SIZE][index % SIZE] = value - '0';
        }
        if (!isValid(board)) {
            throw new IllegalArgumentException("puzzle contains conflicting fixed values");
        }
        return board;
    }

    public static boolean solve(int[][] board) {
        requireBoard(board);
        if (!isValid(board)) {
            return false;
        }
        return solveFrom(board, 0);
    }

    private static boolean solveFrom(int[][] board, int index) {
        while (index < SIZE * SIZE && board[index / SIZE][index % SIZE] != 0) {
            index++;
        }
        if (index == SIZE * SIZE) {
            return true;
        }

        int row = index / SIZE;
        int column = index % SIZE;
        for (int value = 1; value <= SIZE; value++) {
            if (canPlace(board, row, column, value)) {
                board[row][column] = value;
                if (solveFrom(board, index + 1)) {
                    return true;
                }
                board[row][column] = 0;
            }
        }
        return false;
    }

    public static boolean isValid(int[][] board) {
        requireBoard(board);
        for (int row = 0; row < SIZE; row++) {
            for (int column = 0; column < SIZE; column++) {
                int value = board[row][column];
                if (value < 0 || value > SIZE) {
                    return false;
                }
                if (value != 0) {
                    board[row][column] = 0;
                    boolean valid = canPlace(board, row, column, value);
                    board[row][column] = value;
                    if (!valid) {
                        return false;
                    }
                }
            }
        }
        return true;
    }

    private static boolean canPlace(int[][] board, int row, int column, int value) {
        for (int offset = 0; offset < SIZE; offset++) {
            if (board[row][offset] == value || board[offset][column] == value) {
                return false;
            }
        }
        int firstRow = row - row % 3;
        int firstColumn = column - column % 3;
        for (int r = firstRow; r < firstRow + 3; r++) {
            for (int c = firstColumn; c < firstColumn + 3; c++) {
                if (board[r][c] == value) {
                    return false;
                }
            }
        }
        return true;
    }

    private static void requireBoard(int[][] board) {
        if (board == null || board.length != SIZE) {
            throw new IllegalArgumentException("board must be 9-by-9");
        }
        for (int[] row : board) {
            if (row == null || row.length != SIZE) {
                throw new IllegalArgumentException("board must be 9-by-9");
            }
        }
    }

    public static String format(int[][] board) {
        requireBoard(board);
        StringBuilder result = new StringBuilder(SIZE * SIZE);
        for (int[] row : board) {
            for (int value : row) {
                result.append(value == 0 ? '.' : (char) ('0' + value));
            }
        }
        return result.toString();
    }

    private static void check(boolean condition, String message) {
        if (!condition) {
            throw new AssertionError(message);
        }
    }

    public static void main(String[] args) {
        int[][] board = parse(
                "53..7...."
                + "6..195..."
                + ".98....6."
                + "8...6...3"
                + "4..8.3..1"
                + "7...2...6"
                + ".6....28."
                + "...419..5"
                + "....8..79");
        check(solve(board), "expected puzzle to have a solution");
        check(isValid(board), "solution violates Sudoku constraints");
        check(format(board).equals(
                "534678912672195348198342567859761423426853791713924856"
                + "961537284287419635345286179"), "unexpected solution");
        System.out.println(format(board));
    }
}
