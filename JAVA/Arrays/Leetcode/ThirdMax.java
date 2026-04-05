package Leetcode;

public class ThirdMax {
    public static int thirdMax(int[] nums) {

        Integer max1 = null;
        Integer max2 = null;
        Integer max3 = null;

        for (int i = 0; i < nums.length; i++) {
            if ((max1 != null && nums[i] == max1) ||
                    (max2 != null && nums[i] == max2) ||
                    (max3 != null && nums[i] == max3))
                continue;
            if (nums[i] > max1) {
                max2 = max1;
                max1 = nums[i];
            } else if (nums[i] > max2) {
                max3 = max2;
                max2 = nums[i];
            } else if (nums[i] > max3) {
                max3 = nums[i];
            }
        }

        return max3 == null ? max1 : max3;

    }

    public static void main(String[] args) {
        int[] nums = { 1, 5, 3, 2 };
        System.out.println(thirdMax(nums));
    }
}
