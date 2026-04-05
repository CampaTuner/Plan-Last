package Questions;

public class Part2 {

    public static void printArray(int[] nums) {
        for (int i : nums) {
            System.out.print(i + " ");
        }
        System.out.println();
    }

    public static void swap(int[] nums, int i, int j) {
        int temp = nums[i];
        nums[i] = nums[j];
        nums[j] = temp;
    }

    public static void countSort012(int[] arr) {
        int[] freq = new int[3];
        for (int i = 0; i < arr.length; i++) {
            freq[arr[i]]++;
        }

        int k = 0;
        for (int i = 0; i < freq.length; i++) {
            for (int j = 1; j <= freq[i]; j++) {
                arr[k++] = i;
            }
        }

    }

    public static void DuchNationalFlag(int[] nums) {

        int low = 0, mid = 0, high = nums.length - 1;

        while (high >= mid) {
            if (nums[mid] == 0) {
                swap(nums, mid, low);
                low++;
                mid++;
            } else if (nums[mid] == 1) {
                mid++;
            } else { // nums[mid] == 2
                swap(nums, mid, high);
                high--;
            }
        }

    }

    public static void main(String[] args) {
        int arr[] = { 2, 1, 2, 1, 0, 1, 2, 2 };

        DuchNationalFlag(arr);

        printArray(arr);
    }
}
