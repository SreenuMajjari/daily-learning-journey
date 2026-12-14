import java.util.*;

class CountFertilePyramids {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        // Read grid dimensions
        System.out.print("Enter number of rows (m): ");
        int m = sc.nextInt();
        System.out.print("Enter number of columns (n): ");
        int n = sc.nextInt();

        int[][] grid = new int[m][n];

        // Read grid values
        System.out.println("Enter the grid elements (0 or 1) row by row:");
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                grid[i][j] = sc.nextInt();
            }
        }

        CountFertilePyramids solver = new CountFertilePyramids();
        int result = solver.countPyramids(grid);

        System.out.println("Total fertile pyramids and inverse pyramids: " + result);
        sc.close();
    }

    public int countPyramids(int[][] grid) {
        int m = grid.length;
        int n = grid[0].length;
        int totalPyramids = 0;

        // 1. Count upright pyramids (apex at the top)
        int[][] dp = new int[m][n];
        for (int i = m - 1; i >= 0; i--) {
            for (int j = 0; j < n; j++) {
                if (grid[i][j] == 1) {
                    if (i == m - 1 || j == 0 || j == n - 1) {
                        dp[i][j] = 1;
                    } else {
                        dp[i][j] = 1 + Math.min(dp[i + 1][j], 
                                       Math.min(dp[i + 1][j - 1], dp[i + 1][j + 1]));
                    }
                    // Subtract 1 because a single cell (height 1) is not a valid pyramid
                    totalPyramids += dp[i][j] - 1;
                }
            }
        }

        // 2. Count inverse pyramids (apex at the bottom)
        int[][] invDp = new int[m][n];
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                if (grid[i][j] == 1) {
                    if (i == 0 || j == 0 || j == n - 1) {
                        invDp[i][j] = 1;
                    } else {
                        invDp[i][j] = 1 + Math.min(invDp[i - 1][j], 
                                          Math.min(invDp[i - 1][j - 1], invDp[i - 1][j + 1]));
                    }
                    totalPyramids += invDp[i][j] - 1;
                }
            }
        }

        return totalPyramids;
    }
}