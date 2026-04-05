package Leetcode;

import java.util.HashMap;

public class TwoSum {
    public static int[] twoSum(int[] nums, int target) {
        int n = nums.length;

        HashMap<Integer, Integer> m = new HashMap<>();

        for (int i = 0; i < n; i++) {
            int complement = target - nums[i];
            if (m.containsKey(complement)) {
                return new int[] { m.get(complement), i};
            } else {
                m.put(nums[i], i);
            }
        }

        return new int[] { -1, -1 };

    }

    public static void main(String[] args) {
        int arr[] = { -1, -2, -3, -4, -5 };

        int ans[] = twoSum(arr, -8);

        System.out.println(ans[0]);
        System.out.println(ans[1]);
    }
}
