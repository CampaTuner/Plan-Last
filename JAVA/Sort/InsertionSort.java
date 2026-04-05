public class InsertionSort {

    public static void printArray(int[] nums) {
        for (int i : nums) {
            System.out.print(i + ", ");
        }
    }

    public static void sort(int[] nums) {

        int n = nums.length;
        for (int i = 1; i < n; i++) {
            int j = i;

            while (j > 0 && nums[j] < nums[j - 1]) {
                int temp = nums[j];
                nums[j] = nums[j - 1];
                nums[j - 1] = temp;
                j--;
            }
        }

    }

    public static void main(String[] args) {
        int[] nums = { 8, 3, 6, 2, 4, 5 };
        sort(nums);
        printArray(nums);
    }
}
