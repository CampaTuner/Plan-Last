package Problems;
public class PeakIndexInMountainArr {

    public static int findPeakIndex(int[] a) {
        int st = 0;
        int end = a.length - 1;
        int ans = -1;

        while (st <= end) {
            int mid = st + (end - st) / 2;
            if (a[mid] < a[mid + 1]) {
                ans = mid + 1;
                st = mid + 1;
            } else {
                end = mid - 1;
            }
        }

        return ans;
    }

    public static int findPeakElement162(int[] a) {
        int n = a.length;
        int st = 0;
        int end = n - 1;

        while (st <= end) {
            int mid = st + (end - st) / 2;

            if ((mid == 0 || a[mid] > a[mid - 1]) && (mid == n - 1 || a[mid] > a[mid + 1])) {
                return mid;
            }
            if (a[mid] < a[mid + 1]) { // uphill/asc
                st = mid + 1;
            } else {
                end = mid - 1;
            }
        }
        return -1;
    }

    public static void main(String[] args) {
        // int a[] = { 1, 2, 3, 4, 5, 3, 1, 0 };
        // System.out.println("Peak Index: " + findPeakIndex(a));

        int a[] = { 1, 2, 1, 3, 5, 6, 4 };
        System.out.println(findPeakElement162(a));

    }
}
