public class MergeSort {
    
    static void merge(int[] nums, int l, int mid, int r) {

        // find length
        int n1 = mid - l + 1;
        int n2 = r - mid;

        // create array
        int left[] = new int[n1];
        int right[] = new int[n2];

        int i, j, k;

        // fill array
        for (i = 0; i < n1; i++)
            left[i] = nums[l + i];
        for (j = 0; j < n2; j++)
            right[j] = nums[mid + 1 + j];

        // fill original array by small array
        i = 0;
        j = 0;
        k = l;
        while (i < n1 && j < n2)
            if (left[i] <= right[j])
                nums[k++] = left[i++];
            else
                nums[k++] = right[j++];

        // if any array element missed
        while (i < n1)
            nums[k++] = left[i++];
        while (j < n2)
            nums[k++] = right[j++];

    }

    static void mergeSort(int[] nums, int l, int r) {

        if (l >= r)
            return;

        int mid = (l + r) / 2;
        mergeSort(nums, l, mid);
        mergeSort(nums, mid + 1, r);

        merge(nums, l, mid, r);

    }

    public static void main(String[] args) {
        int nums[] = { 7, 20,2, 4, 11, 8, 2, 1 };
        int n = nums.length;

        mergeSort(nums, 0, n - 1);

        for (int i : nums) {
            System.out.print(i + ", ");
        }

    }
}
