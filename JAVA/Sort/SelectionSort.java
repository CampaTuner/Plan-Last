public class SelectionSort {

    public static void printArray(int[] nums) {
        for (int i : nums) {
            System.out.print(i + ", ");
        }
    }

    public static void sort(int[] nums) {
        int n = nums.length;

        for (int i = 0; i < n; i++) {

            int min_index = i;

            for (int j = i + 1; j < n; j++) {
                if (nums[j] < nums[min_index]) {
                    min_index = j;
                }
            }

            if (i != min_index) {
                int temp = nums[min_index];
                nums[min_index] = nums[i];
                nums[i] = temp;
            }

        }

    }

    public static void main(String[] args) {
        int[] arr = { 7, 5, 4, 2, 3 };

        sort(arr);

        printArray(arr);

    }
}
