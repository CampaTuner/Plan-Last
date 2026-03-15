import java.util.ArrayList;

public class Practice {

    public static void binary(String str, int k) {

        if (k == 0) {
            System.out.println(str);
            return;
        }

        binary(str + "0", k - 1);
        binary(str + "1", k - 1);
    }

    public static void permutation(String str, String curr) {

        if (str.length() == 0) {
            System.out.println(curr);
            return;
        }

        for (int i = 0; i < str.length(); i++) {

            char firstChar = str.charAt(i);

            String leftString = str.substring(0, i);
            String rightString = str.substring(i + 1);

            String restString = leftString + rightString;
            permutation(restString, curr + firstChar);
        }
    }

    public static void subsequence(String str, String curr) { // abc

        if (str.length() == 0) {
            System.out.println(curr);
            return;
        }

        char firstChar = str.charAt(0); // a
        String restStr = str.substring(1); // bc

        subsequence(restStr, curr + firstChar); // f("bc", "a")
        subsequence(restStr, curr); // f("bc", "")

    }

    public static void subsets(int[] nums, int idx, int curr) {

        if (idx == nums.length) {
            System.out.println(curr);
            return;
        }

        int firstNum = nums[idx];
        subsets(nums, idx + 1, curr * 10 + firstNum);
        subsets(nums, idx + 1, curr);
    }

    public static void subsetsSum(int[] nums, int k, int idx, int curr, int sum) {
        if (idx == nums.length) {
            if (sum == k) {
                System.out.print(curr + " ");
            }
            return;
        }

        int firstNum = nums[idx];
        subsetsSum(nums, k, idx + 1, curr * 10 + firstNum, sum + nums[idx]);
        subsetsSum(nums, k, idx + 1, curr, sum);
    }

    public static int bestPath(int[] h, int idx) {

        if (idx == h.length - 1) {
            return 0;
        }

        int minCostInOp1 = Math.abs(h[idx] - h[idx + 1]) + bestPath(h, idx + 1);
        if (idx == h.length - 2) {
            return minCostInOp1;
        }
        int minCostInOp2 = Math.abs(h[idx] - h[idx + 2]) + bestPath(h, idx + 2);

        return Math.min(minCostInOp1, minCostInOp2);

    }

    public static void keypadCombination(String st, String[] kp, String curr) { // "23"

        if (st.length() == 0) {
            System.out.println(curr);
            return;
        }

        char firstChar = st.charAt(0); // "2"
        String currString = kp[firstChar - '0']; // "abc"

        for (int i = 0; i < currString.length(); i++) { // 0 1 2
            keypadCombination(st.substring(1), kp, curr + currString.charAt(i));
            // f("3", kp, "a")
            // f("3", kp, "b")
            // f("3", kp, "c")
        }
    }

    public static void main(String[] args) {
        String st = "abc";
        String combo = "23456789";
        int[] nums = { 1, 2, 1 };
        int[] heights = { 10, 70, 30, 40 };
        String[] kp = { "", "", "abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz" };
        // binary("", 3);
        // permutation(st, "");
        // subsequence(st, "");
        // subsets(nums, 0, 0);
        // subsetsSum(nums, 2, 0, 0, 0);
        // System.out.println("Min Cost: " + bestPath(heights, 0));
        // keypadCombination(combo, kp, "");

    }
}
