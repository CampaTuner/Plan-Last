public class BSIn2DArray {

    public static boolean searchMatrixI(int[][] matrix, int target) { // O(log(m*n))
        // no of rows = n, no of cols = m
        int n = matrix.length;
        int m = matrix[0].length;

        int st = 0, end = n * m - 1;

        while (st <= end) {
            int mid = st + (end - st) / 2; // 1d Index
            int mid_ele = matrix[mid / m][mid % m];

            if (mid_ele == target) {
                return true;
            }

            if (target < mid_ele) {
                end = mid - 1;
            } else {
                st = mid - 1;
            }

        }
        return false;

    }

    public static boolean searchMatrixII(int[][] matrix, int target) { // O(m + n)
        int n = matrix.length, m = matrix[0].length;
        int i = 0, j = m - 1;
        while (i < n && j >= 0) {// i++ so <n and j-- so >= 0
            if (matrix[i][j] == target)
                return true;

            if (target < matrix[i][j]) {
                j--; // move left
            } else {
                i++; // move down
            }
        }
        return false;
    }

    public static void main(String[] args) {
        int[][] arr1 = {
                { 1, 3, 5, 7 },
                { 10, 11, 16, 20 },
                { 23, 30, 34, 60 }
        };
        System.out.println(searchMatrixI(arr1, 11));

        int[][] arr2 = {
                { 2, 4, 6, 8 },
                { 5, 6, 7, 20 },
                { 7, 11, 13, 25 },
                { 12, 14, 17, 30 }
        };
        System.out.println(searchMatrixII(arr2, 17));

    }
}
