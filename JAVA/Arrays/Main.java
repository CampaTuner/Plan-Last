import java.lang.Math;

public class Main {

    static void printArray(int arr[]) {
        for (int ele : arr) {
            System.err.print(ele + " ");
        }
        System.err.println();
    }

    public static void merge(int[] nums1, int m, int[] nums2, int n) {
        int k = 0;

        for (int i = m; i < m + n; i++) {
            if (nums1[i] == 0) {
                nums1[i] = nums2[k++];

                int j = i;
                while (j > 0) {
                    if (nums1[j] < nums1[j - 1]) {
                        int temp = nums1[j];
                        nums1[j] = nums1[j - 1];
                        nums1[j - 1] = temp;
                    }
                    j--;
                }

            }
        }

    }

    public static void main(String[] args) {
        int[] nums1 = { -1, 0, 0, 3, 3, 3, 0, 0, 0 };
        int m = 6;
        int[] nums2 = { 1, 2, 2 };
        int n = 3;
        merge(nums1, m, nums2, n);
        printArray(nums1);

    }
}