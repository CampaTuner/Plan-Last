package Practice;

public class Sort {
    public static void printArray(int[] nums) {
        for (int i : nums) {
            System.out.print(i + ", ");
        }
    }

    public static void swap(int[] nums, int i, int j) {
        int temp = nums[i];
        nums[i] = nums[j];
        nums[j] = temp;
    }

    public static void bubbleSort(int[] nums) {
        int n = nums.length;
        for (int i = 0; i < n - 1; i++) {

            boolean swapped = false;
            for (int j = 0; j < n - 1 - i; j++) {
                if (nums[j + 1] < nums[j]) {
                    swap(nums, j + 1, j);
                    swapped = true;
                }
            }
            if (!swapped)
                return;
        }
    }

    public static void selectionSort(int[] nums) {
        int n = nums.length;
        for (int i = 0; i < n; i++) {
            int min_index = i;

            for (int j = i + 1; j < n; j++) {
                if (nums[j] < nums[min_index]) {
                    min_index = j;
                }
            }

            if (i != min_index)
                swap(nums, i, min_index);
        }

    }

    public static void insertionSort(int[] nums) {
        int n = nums.length;

        for (int i = 1; i < n; i++) {
            int j = i;
            while (nums[j] < nums[j - 1]) {
                swap(nums, j, j - 1);
                j--;
            }

        }
    }

    public static void main(String[] args) {
        int[] arr = { 1, 3, 5, 4, 2, 3 };

        // bubbleSort(arr);
        // selectionSort(arr);
        insertionSort(arr);

        printArray(arr);
    }

}
