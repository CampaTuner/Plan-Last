package Problems;

public class RotateArray {

    public static int findMinimumInRotateArrayBS(int nums[]) {
        int n = nums.length;
        int ans = -1;

        int st = 0, end = n - 1;
        int lastElement = nums[end];

        while (st <= end) {
            int mid = st + (end - st) / 2;
            if (nums[mid] <= lastElement) {
                ans = mid;
                end = mid - 1;
            } else {
                st = mid + 1;
            }
        }

        return ans;

    }

    public static int findMinimumInRotateArrayBS(int nums[], int target) {
        int n = nums.length;
        int st = 0;
        int end = n - 1;

        while (st <= end) {
            int mid = st + (end - st) / 2;
            if (nums[mid] == target)
                return mid;

            if (nums[st] < nums[mid]) {
                if (target >= nums[st] && target < nums[mid]) {
                    end = mid - 1;
                } else {
                    st = mid + 1;
                }
            } else {
                if (target > nums[mid] && target <= nums[end]) {
                    st = mid + 1;
                } else {
                    end = mid - 1;
                }
            }
        }

        return -1;

    }

    public static boolean findElementsPresenceInRotateDuplicaleBS(int nums[], int target) {
        int n = nums.length;
        int st = 0;
        int end = n - 1;

        while (st <= end) {
            int mid = st + (end - st) / 2;
            if (nums[mid] == target) {
                return true;
            } else if (nums[st] == nums[mid] && nums[mid] == nums[end]) {
                st++;
                end--;
            } else if (nums[st] < nums[mid]) {
                if (target >= nums[st] && target < nums[mid]) {
                    end = mid - 1;
                } else {
                    st = mid + 1;
                }
            } else {
                if (target > nums[mid] && target <= nums[end]) {
                    st = mid + 1;
                } else {
                    end = mid - 1;
                }
            }
        }

        return false;
    }

    public static void main(String[] args) {

        int[] arr = { 0, 0, 0, 1, 1, 1, 2, 0, 0, 0 };
        // int[] arr = { 1, 1, 1, 1, 1, 1, 2, 3, 1, 1 };
        // System.out.print(findMinimumInRotateArrayBS(arr)); // { 10, 1, 2, 3, 4 }
        // System.out.println(findMinimumInRotateArrayBS(arr, 2));
        System.out.println(findElementsPresenceInRotateDuplicaleBS(arr, 2));

    }
}