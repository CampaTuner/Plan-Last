class hello {

    constructor(name, age) { // constructor method
        this.name = name;
        this.age = age;
        console.log("in constructor");
    }

    message() { // prototype method
        console.log(`Hello ${this.name} your age is ${this.age}`);
    }

    static name() { // static method (we don'nt need create obj for static method)
        console.log("In static");
    }
}

let a = new hello("Rounak", 21);
// a.name = "Rounak"

a.message();
// a.name(); // can not 
hello.name()

