package Practice;

public class CountSort {

    public static int findMax(int[] arr) {
        int max = Integer.MIN_VALUE;

        for (int i = 0; i < arr.length; i++) {
            if (max < arr[i]) {
                max = arr[i];
            }
        }

        return max;
    }

    public static void countSort(int[] nums) {

        int max = findMax(nums);

        int freq[] = new int[max + 1];

        for (int i = 0; i <= freq.length; i++) {
            freq[nums[i]]++;
        }

        int k = 0;
        for (int i = 0; i < freq.length; i++) {
            for (int j = 0; j < freq[i]; j++) {
                nums[k++] = i;
            }
        }

    }

    public static void main(String[] args) {
        int[] arr = { 1, 4, 5, 3, 2, 1, 4 };
        countSort(arr);

        for (int i = 0; i < arr.length; i++) {
            System.out.print(arr[i] + ", ");
        }
    }
}
