package Questions;

public class Part1 {
    public static void printArray(int[] nums) {
        for (int i : nums) {
            System.out.print(i + " ");
        }
        System.out.println();
    }

    public static void swap(int[] nums, int i, int j) {
        int temp = nums[i];
        nums[i] = nums[j];
        nums[j] = temp;
    }

    public static void sort(int nums[]) {

        int n = nums.length;
        if (n <= 1) // corner / edge case
            return;

        int x = -1;
        int y = -1;

        for (int i = 1; i < n; i++) {

            if (nums[i - 1] > nums[i]) {
                if (x == -1) {
                    x = i - 1;
                    y = i;
                } else {
                    y = i;
                }
            }

        }

        swap(nums, x, y);
    }

    public static void reArrangeNums(int nums[]) {

        int l = 0;
        int r = nums.length - 1;

        while (l < r) {
            while (nums[l] < 0)
                l++;
            while (nums[r] >= 0)
                r--;

            if (l < r)
                swap(nums, l++, r--);

        }

    }

    public static void main(String[] args) {
        int a[] = { 3, -8, 6, -7, 5, 0, 9, -10 };
        printArray(a);
        // sort(a);
        reArrangeNums(a);
        printArray(a);
    }
}
