"use strict";
// object shapes -> simillar to interfaces
// union types (A | B)
// intersection types (A & B)
const person1 = {
    id: 1,
    address: "Kolkata",
    salary: 12
};
function nextActionCheck(s) {
    switch (s) {
        case 'new':
            return 'paid';
        case 'paid':
            return 'pending';
        default:
            return 'new';
    }
}
