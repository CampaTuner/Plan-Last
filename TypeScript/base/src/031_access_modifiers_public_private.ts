

// public -> default -> access anywhere
// private -> block access outside the class

class BankAccount {
    public owner: string;

    private balance = 0;
    #otp = 123456 // consider as private

    constructor(owner: string) {
        this.owner = owner
    }

    deposit(amount: number) {
        if (amount <= 0) throw new Error('amount must be positive')
        this.balance += amount
    }

    getBalance() {
        return this.balance
    }

    verifyOtp(code: number) {
        return this.#otp === code;
    }

}

const acc = new BankAccount("Rounak Basak")
// acc.deposit(0) // throw Error
acc.deposit(5000)
console.log(acc.getBalance());
