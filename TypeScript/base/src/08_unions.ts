// value -> this OR that

function printId(id: string | number) {
    if (typeof id == 'string') {
        console.log(id.toLowerCase());
    } else {
        console.log(id.toFixed(2));
    }
}

// object union
type Admin = { role: 'Admin', permissons: string[] }
type Customer = { role: 'Customer', loyaltyPoints: number }

function describeUser(u: Admin | Customer) {
    if (u.role === "Admin") {
        console.log(u.permissons);
    } else {
        console.log(u.role);
    }
}

function describeUserWithInOperator(u: Admin | Customer) {
    if ('permissons' in u) {
        console.log(u.role, u.permissons);
    } else {
        console.log(u.loyaltyPoints, u.role);

    }
}

// Array of Unions and Union of Arrays
const arrOfUnion: (string | number)[] = ["a", 1, "b", 23.5]
const unionOfArrs: string[] | number[] = [1, 3, 4, 6] // only num[] or str[]

// unionOfArrs.push("a")


// 1:08:40