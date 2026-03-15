// get
// set

class Temparature {
    #c = 0;
    constructor(celsius: number) {
        this.celsius = celsius
    }

    get celsius(): number {
        return this.#c
    }

    set celsius(value: number) {
        console.log('hh');

        if (Number.isNaN(value)) throw new Error('not a number! please check input')
        this.#c = value
    }

    get fahrenheit(): number {
        return (this.#c * 9) / 5 + 32
    }

    set fahrenheit(f: number) {
        this.celsius = ((f - 32) * 5) / 9
    }
}

const t = new Temparature(25)
t.fahrenheit = 212
console.log(t.fahrenheit);
