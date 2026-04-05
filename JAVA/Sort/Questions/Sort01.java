package Questions;

public class Sort01 {

    public static void printArray(int[] nums) {
        for (int i : nums) {
            System.out.print(i + " ");
        }
        System.out.println();
    }

    static void swap(int[] nums, int i, int j) {
        int temp = nums[j];
        nums[j] = nums[i];
        nums[i] = temp;
    }

    public static void sort01(int[] arr) {
        int left = 0;
        int right = arr.length - 1;

        while (left < right) {
            if (arr[left] != 0 && arr[right] != 1) {
                swap(arr, right, left);
            }
            left++;
            right--;
        }

    }

    public static void main(String[] args) {
        int[] nums = { 1, 0, 1, 1, 1, 0, 0, 1, 0 };
        printArray(nums);
        sort01(nums);
        printArray(nums);
    }
}
