public class Why {

    public static class Student {
        String name;
        int rno;
        double percent;
    }

    public static void fun(Student x) {
        System.out.println(x.name + " " + x.rno + " " + x.percent);
    }

    // pass by value or reference
    public static void change(int x) {
        x = 7;
    }

    public static void change(Student x) {
        x.name = "Rohan";
    }

    public static void main(String[] args) {
        /*
         * we can also create inside main but we dont' why??
         * aukat of Student is inside of main func
         */
        // class Student {
        // String name;
        // int rno;
        // double percent;
        // }
        Student s1 = new Student();
        s1.name = "Rounak";
        s1.rno = 76;
        s1.percent = 92.5;

        // System.out.println(s1.name);
        s1.name = "Ragav";
        // System.out.println(s1.name);

        int x = 5;
        // System.out.println(x);
        change(x); // pass by value
        // System.out.println(x);

        System.out.println(s1.name);
        change(s1); // classes are passed by refence  
        System.out.println(s1.name);

    }

}
