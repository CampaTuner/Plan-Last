import java.util.Scanner;

public class D {

    static void printArray(int arr[]) {
        for (int ele : arr) {
            System.err.print(ele + " ");
        }
        System.err.println();
    }

    static void swap(int a, int b) {

        System.out.println("Value after swaping " + a + " " + b);

        int temp = a;
        a = b;
        b = temp;

        System.out.println("Value before swaping " + a + " " + b);
    }

    static void swapWithoutTemp(int a, int b) {

        System.out.println("Value after swaping " + a + " " + b);

        a = a + b;
        b = a - b;
        a = a - b;

        System.out.println("Value before swaping " + a + " " + b);
    }

    static void reverseArray(int[] arr) {

        int tempArr[] = new int[arr.length];

        int j = 0;
        // store reversed in temp array
        for (int i = arr.length - 1; i >= 0; i--) {
            tempArr[j++] = arr[i];
        }

        // copy back to original array
        for (int i = 0; i < arr.length; i++) {
            arr[i] = tempArr[i];
        }
    }

    static void reverseArrayOptimised(int[] arr) {

        int n = arr.length - 1;
        int i = 0;

        while (i < n) {
            // swaping without third variable
            arr[i] = arr[i] + arr[n];
            arr[n] = arr[i] - arr[n];
            arr[i] = arr[i] - arr[n];

            i++;
            n--;
        }

    }

    static void rotateArrayByK(int[] arr, int k) {

        k = k % arr.length;

        for (int i = 0; i < k; i++) {

            int last_ele = arr[arr.length - 1];

            for (int j = arr.length - 1; j > i; j--) {
                arr[j] = arr[j - 1];
            }
            arr[i] = last_ele;
        }

    }

    static int[] makeFrequenyArray(int[] arr) {
        int[] freq = new int[10001];

        for (int i = 0; i < arr.length; i++) {
            freq[arr[i]]++;
        }

        return freq;
    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);
        System.out.println("Enter array size: ");
        int n = sc.nextInt();

        int arr[] = new int[n];
        System.out.println("Enter " + n + " elements: ");
        for (int i = 0; i < n; i++) {
            arr[i] = sc.nextInt();
        }

        int[] freq = makeFrequenyArray(arr);

        System.out.println("Enter number of queries ");
        int q = sc.nextInt();

        while (q > 0) {
            System.out.println("Enter number to be searched: ");
            int x = sc.nextInt();
            if (freq[x] > 0) {
                System.out.println("YES");
            } else {
                System.out.println("NO");
            }
            q--;
        }

    }
}
