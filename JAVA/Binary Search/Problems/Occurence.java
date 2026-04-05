package Problems;

public class Occurence {

    public static int firstOccurence(int[] nums, int target) {
        int st = 0;
        int end = nums.length - 1;

        int idx = -1;

        while (st <= end) {
            int mid = st + (end - st) / 2;

            if (nums[mid] == target) {
                idx = mid;
                end = mid - 1;
            } else if (nums[mid] > target) {
                end = mid - 1;
            } else {
                st = mid + 1;
            }
        }

        return idx;

    }

    public static int lastOccurence(int[] nums, int target) {
        int st = 0;
        int end = nums.length - 1;

        int lo = -1;
        while (st <= end) {
            int mid = st + (end - st) / 2;
            if (nums[mid] == target) {
                lo = mid;
                st = mid + 1;
            } else if (nums[mid] > target) {
                end = mid - 1;
            } else {
                st = mid + 1;
            }
        }
        return lo;
    }

    public static void main(String[] args) {
        int[] arr = { 2, 5, 5, 5, 6, 6, 7, 8, 8, 9, 9, 9 };
        int target = 5;
        System.out.println(firstOccurence(arr, target));
        System.out.println(lastOccurence(arr, target));
    }

}
