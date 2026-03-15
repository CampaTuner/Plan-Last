

// protected -> can use in class and subclass

class Animal {
    protected energy = 23;
    eat(amount: number) {
        this.energy = Math.min(100, this.energy + amount)
    }
}

class Dog extends Animal {
    run() {
        this.energy -= 10
    }
    status() {
        return this.energy
    }
}

const d = new Dog()
d.eat(130)
d.run()
// d.energy // produce error bcz protected
console.log(d.status());


// 4:00:00