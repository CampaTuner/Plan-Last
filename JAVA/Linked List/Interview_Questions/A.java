package Interview_Questions;

public class A {

    public static class ListNode {
        int val;
        ListNode next;

        ListNode(int x) {
            this.val = x;
            this.next = null;
        }
    }

    public static class LinkedList {
        ListNode head = null;
        ListNode tail = null;

        void add(int data) {

            ListNode node = new ListNode(data);

            if (head == null) {
                head = node;
                tail = node;
            } else {
                tail.next = node;
                tail = node;
            }
        }

        void display() {
            ListNode temp = head;
            while (temp != null) {
                System.out.print(temp.val + " ");
                temp = temp.next;
            }
            System.out.println();
        }

        int size(ListNode head) {
            ListNode temp = head;
            int len = 0;
            while (temp != null) {
                temp = temp.next;
                len++;
            }
            return len;
        }

        public ListNode nthNodeFromEnd(ListNode head, int n) {
            ListNode temp = head;

            if (n <= 0) {
                return temp;
            }

            for (int i = 0; i < size(head) - n; i++) {
                temp = temp.next;
            }

            return temp;
        }

        public ListNode nthNodeFromEndOptimised(ListNode head, int n) {
            ListNode fast = head;
            ListNode slow = head;

            for (int i = 1; i <= n; i++) {
                fast = fast.next;
            }

            while (fast != null) {
                fast = fast.next;
                slow = slow.next;
            }

            return slow;
        }

        public ListNode removeNthFromEnd(ListNode head, int n) {
            ListNode fast = head;
            ListNode slow = head;

            for (int i = 1; i <= n; i++) {
                fast = fast.next;
            }

            if (fast == null) {
                head = head.next;
                return head;
            }

            while (fast.next != null) {
                fast = fast.next;
                slow = slow.next;
            }

            slow.next = slow.next.next;
            return slow;
        }

        public ListNode middleNode(ListNode head) {
            ListNode fast = head;
            ListNode slow = head;

            while (fast != null && fast.next.next != null) {
                slow = slow.next;
                fast = fast.next.next;
            }

            return slow;
        }

    }

    public static void main(String[] args) {
        LinkedList ll = new LinkedList();
        ll.add(1);
        ll.add(2);
        ll.add(3);
        ll.add(4);
        // ll.add(5);

        ll.display();

        // System.out.println(ll.nthNodeFromEnd(ll.head, 0).val);
        // System.out.println(ll.nthNodeFromEndOptimised(ll.head, 2).val);

        // ll.removeNthFromEnd(ll.head, 5);
        System.out.println(ll.middleNode(ll.head).val);

    }

}
