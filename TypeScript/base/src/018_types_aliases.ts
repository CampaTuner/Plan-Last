
// object shapes -> simillar to interfaces
// union types (A | B)
// intersection types (A & B)

type Person1 = {
    id: number;
    address: string;
    salary: number
}
const person1: Person1 = {
    id: 1,
    address: "Kolkata",
    salary: 12
}

type Status = 'new' | 'paid' | 'pending'
function nextActionCheck(s: Status): string {
    switch (s) {
        case 'new':
            return 'paid'
        case 'paid':
            return 'pending'
        default:
            return 'new';
    }
}

type ToMerge1 = { price: number }
type ToMerge2 = { stock: number }
type ToMergedProductInfo = Person1 & ToMerge1 & ToMerge2

