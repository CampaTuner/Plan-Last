package Interview_Questions;

public class B {
    public static class ListNode {
        int val;
        ListNode next;

        ListNode(int x) {
            this.val = x;
            this.next = null;
        }
    }

    static void display(ListNode head) {
        ListNode temp = head;
        while (temp != null) {
            System.out.print(temp.val + " ");
            temp = temp.next;
        }
        System.out.println();
    }

    static ListNode getIntersectionNode(ListNode headA, ListNode headB) {

        int sizeOfA = 0;
        ListNode temp = headA;
        while (temp != null) {
            temp = temp.next;
            sizeOfA++;
        }

        int sizeOfB = 0;
        temp = headB;
        while (temp != null) {
            temp = temp.next;
            sizeOfB++;
        }

        int step = Math.abs(sizeOfA - sizeOfB);
        temp = sizeOfA > sizeOfB ? headA : headB;

        for (int i = 1; i <= step; i++) {
            temp = temp.next;
        }

        if (sizeOfA > sizeOfB) {
            headA = temp;
        } else {
            headB = temp;
        }

        while (headA != null || headB != null) {

            if (headA == headB) {
                return headA;
            }
            headA = headA.next;
            headB = headB.next;
        }

        return null;

    }

    

    public static void main(String[] args) {
        /*
         * // 30 → 40 → 50
         * ListNode common = new ListNode(30);
         * common.next = new ListNode(40);
         * common.next.next = new ListNode(50);
         * 
         * // 10 → 20
         * ListNode headA = new ListNode(10);
         * headA.next = new ListNode(20);
         * headA.next.next = common;
         * 
         * // 5 → 15 → 25
         * ListNode headB = new ListNode(5);
         * headB.next = new ListNode(15);
         * headB.next.next = new ListNode(25);
         * headB.next.next.next = common;
         */





    }
}
