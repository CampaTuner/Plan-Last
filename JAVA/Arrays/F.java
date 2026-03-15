import java.util.Scanner;

public class F {

    static void printArray(int arr[]) {
        for (int ele : arr) {
            System.err.print(ele + " ");
        }
        System.err.println();
    }

    static void makePrefixSumArray(int[] arr) {
        // int sum = 0;
        // for (int i = 0; i < arr.length; i++) {
        // arr[i] = arr[i] + sum;
        // sum = arr[i];
        // }
        for (int i = 1; i < arr.length; i++) {
            arr[i] += arr[i - 1];
        }
    }

    static void sumOfGivenRange(int[] arr) {

        Scanner sc = new Scanner(System.in);
        makePrefixSumArray(arr);
        while (true) {
            System.out.println("Enter l and r: ");
            int l = sc.nextInt();
            int r = sc.nextInt();
            if (r > arr.length)
                break;

            System.out.println("Enter choice (1/0): ");
            int choice = 1;

            if (choice == 1) {
                System.out.println("Ans: " + (arr[r] - arr[l - 1]));
            } else {
                break;
            }
        }
        sc.close();
    }

    static boolean equalSumPartition(int[] arr) {

        int totalSum = 0;
        for (int i : arr) {
            totalSum += i;
        }

        int prefixSum = 0;
        for (int i = 0; i < arr.length; i++) {
            prefixSum += arr[i];

            int suffixSum = totalSum - prefixSum;
            if (prefixSum == suffixSum) {
                return true;
            }
        }

        return false;
    }

    public static void main(String[] args) {

        int arr[] = {  2, 4, 6 };
        printArray(arr);
        // makePrefixSumArray(arr);
        // sumOfGivenRange(arr);
        System.out.println("Equal sum patition possible: " + equalSumPartition(arr));
        // printArray(arr);

    }
}
