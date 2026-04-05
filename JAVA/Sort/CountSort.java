public class CountSort {
    public static void printArray(int[] nums) {
        for (int i : nums) {
            System.out.print(i + ", ");
        }
    }

    public static int findMax(int[] nums) {
        int max = Integer.MIN_VALUE;
        for (int i = 0; i < nums.length; i++) {
            if (nums[i] > max)
                max = nums[i];
        }
        return max;
    }

    public static void sort(int[] nums) {
        int max = findMax(nums);
        int freq[] = new int[max + 1];

        for (int i = 0; i < nums.length; i++) {
            freq[nums[i]]++;
        }

        int k = 0;
        for (int i = 0; i < freq.length; i++) {
            for (int j = 1; j <= freq[i]; j++) {
                nums[k++] = i;
            }
        }

    }

    public static void main(String[] args) {
        int[] arr = { 3, 2, 2, 3, 4, 4, 4, 1, 5 };
        sort(arr);
        printArray(arr);
    }
}
