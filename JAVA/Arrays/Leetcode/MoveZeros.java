package Leetcode;

public class MoveZeros {

    public static void moveZeroes(int[] nums) {
        int len = nums.length;
        int nz = 0;
        int z = 0;

        while (nz < len) {
            if (nums[nz] == 0) {
                nz++;
            } else {
                int temp = nums[z];
                nums[z] = nums[nz];
                nums[nz] = temp;

                nz++;
                z++;
            }
        }
    }

    public static void main(String[] args) {
        int[] arr = { 0, 1, 0, 3, 12 };

        moveZeroes(arr);

        for (int i : arr) {
            System.out.print(i + " ");
        }

    }
}
