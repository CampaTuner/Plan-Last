package Leetcode;

public class MaximumSubarraySum {
    public static int maxSubArray(int[] nums) {
        int max_sum = nums[0];
        int n = nums.length;

        int sum = nums[0];

        for (int i = 1; i < n; i++) {
            if (sum >= 0) {
                sum += nums[i];
            } else {
                sum = nums[i];
            }

            max_sum = Math.max(max_sum, sum);
        }

        return max_sum;
    }

    public static void main(String[] args) {
        int[] arr = { 5, 4, -1, 7, 8 };
        System.out.println(maxSubArray(arr));
    }
}
