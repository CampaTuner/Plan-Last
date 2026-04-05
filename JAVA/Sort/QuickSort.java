public class QuickSort {

    static void swap(int[] nums, int i, int j) {
        int temp = nums[j];
        nums[j] = nums[i];
        nums[i] = temp;
    }

    static int partition(int[] nums, int st, int end) {

        // choose pivot
        int pivotElement = nums[st];
        int smallerCount = 0;

        for (int i = st + 1; i <= end; i++) {
            if (nums[i] <= pivotElement)
                smallerCount++;
        }
        int actualPivotIndex = st + smallerCount;

        // put it to its right position
        swap(nums, st, actualPivotIndex);

        // re-arrange elements before and after pivot
        int i = st;
        int j = end;
        while (i < actualPivotIndex && j > actualPivotIndex) {
            while (nums[i] <= pivotElement)
                i++;
            while (nums[j] > pivotElement)
                j--;

            if (i < actualPivotIndex && j > actualPivotIndex) {
                swap(nums, i, j);
                i++;
                j--;
            }
        }

        return actualPivotIndex;
    }

    static void quickSort(int[] arr, int st, int end) {

        if (st >= end)
            return;

        int pivotIndex = partition(arr, st, end);
        quickSort(arr, st, pivotIndex - 1);
        quickSort(arr, pivotIndex + 1, end);

    }

    public static void main(String[] args) {
        int nums[] = { 7, 20, 2, 4, 11, 8, 2, 1 };
        int n = nums.length;

        quickSort(nums, 0, n - 1);

        for (int i : nums) {
            System.out.print(i + ", ");
        }
    }
}
