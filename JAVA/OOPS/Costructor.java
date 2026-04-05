class Human {
    

    public static void main(String[] args) {

        // Parameterized Constructor
        Man c2 = new Man("Rounak", 21);
        Man c3 = new Man("Rounak", 21);
        // c2.display();
        // c2.school = "DPS"; // can't

        // Human.noOfHumans = 23;
        System.out.println(c2.getNoOfMans());
        System.out.println(Man.getNoOfMans());

    }
}