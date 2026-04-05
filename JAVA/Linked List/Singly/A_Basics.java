package Singly;

public class A_Basics {
    public static class Node {
        int data; // value
        Node next; // address of next node

        Node(int data) {
            this.data = data;
        }
    }

    public static void display(Node head) {
        for (Node temp = head; temp != null; temp = temp.next) {
            // System.out.println(temp.data);
        }

        Node temp = head;
        while (temp != null) {
            System.out.print(temp.data + (temp.next != null ? ", " : "\n"));
            temp = temp.next;
        }
    }

    public static void displayRecursively(Node head) {
        if (head == null) {
            System.out.println();
            return;
        }

        System.out.print(head.data + (head != null ? ", " : "\n"));
        displayRecursively(head.next);
    }

    public static void displayRecursivelyReverse(Node head) {
        if (head == null) {
            return;
        }

        displayRecursivelyReverse(head.next);
        System.out.print(head.data + (head != null ? ", " : "\n"));
    }

    public static int length(Node head) {
        int len = 0;
        Node temp = head;
        while (temp != null) {
            temp = temp.next;
            len++;
        }
        return len;
    }

    public static int lengthRecursively(Node head) {
        if (head == null) {
            return 0;
        }

        return 1 + lengthRecursively(head.next);
    }

    public static void insertAtEnd(Node head, int val) {

        Node lastNode = head;
        while (lastNode.next != null) {
            lastNode = lastNode.next;
        }

        Node temp = new Node(val);
        lastNode.next = temp;

    }

    public static void main(String[] args) {
        Node a = new Node(5); // head
        Node b = new Node(3);
        Node c = new Node(9);
        Node d = new Node(8);
        Node e = new Node(16);
        // 5 -> 3 -> 9 -> 8 -> 16

        a.next = b;
        b.next = c;
        c.next = d;
        d.next = e;

        // System.out.println(a.data);
        // System.out.println(a.next.data);
        // System.out.println(a.next.next.data);
        // System.out.println(a.next.next.next.data);
        // System.out.println(a.next.next.next.next.data);

        // display(a);
        // displayRecursively(a);
        // displayRecursivelyReverse(a);

        // System.out.println("Length is: " + length(a));
        // System.out.println("Length is: " + lengthRecursively(a));
        insertAtEnd(a, 100);
        display(a);

    }
}
