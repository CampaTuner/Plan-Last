package Practice;

public class MergeQuick {
    public static void printArray(int[] nums) {
        for (int i : nums) {
            System.out.print(i + ", ");
        }
    }

    public static void merge(int[] arr, int l, int mid, int r) {
        int n1 = mid - l + 1;
        int n2 = r - mid;

        int left[] = new int[n1];
        int right[] = new int[n2];

        for (int i = 0; i < n1; i++)
            left[i] = arr[l + i];

        for (int j = 0; j < n2; j++)
            right[j] = arr[mid + 1 + j];

        int i = 0;
        int j = 0;
        int k = l;

        while (i < n1 && j < n2) {
            if (left[i] <= right[j])
                arr[k++] = left[i++];
            else
                arr[k++] = right[j++];
        }

        while (i < n1)
            arr[k++] = left[i++];

        while (j < n2)
            arr[k++] = right[j++];

    }

    public static void mergeSort(int[] arr, int l, int r) {

        if (l == r)
            return;

        int mid = (l + r) / 2;
        mergeSort(arr, l, mid);
        mergeSort(arr, mid + 1, r);

        merge(arr, l, mid, r);
    }

    static void swap(int[] nums, int i, int j) {
        int temp = nums[j];
        nums[j] = nums[i];
        nums[i] = temp;
    }

    public static int partition(int[] arr, int start, int end) {

        int pivot_ele = arr[start];

        int count_small_ele = 0;
        for (int i = start + 1; i <= end; i++) {
            if (arr[i] <= pivot_ele)
                count_small_ele++;
        }

        int pivot_index = start + count_small_ele;
        swap(arr, start, pivot_index);

        int i = start;
        int j = end;

        while (i < pivot_index && j > pivot_index) {
            while (arr[i] < pivot_ele)
                i++;
            while (arr[j] > pivot_ele)
                j--;

            if (i < pivot_index && j > pivot_index)
                swap(arr, i++, j--);
        }

        return pivot_index;
    }

    public static void quickSort(int[] arr, int start, int end) {

        if (start >= end)
            return;

        int pivot_index = partition(arr, start, end);

        quickSort(arr, start, pivot_index - 1);
        quickSort(arr, pivot_index + 1, end);
    }

    public static void main(String[] args) {
        int[] arr = { 1, 3, 5, 4, 2, 3 };

        // mergeSort(arr, 0, arr.length - 1);
        quickSort(arr, 0, arr.length - 1);

        printArray(arr);
    }
}
