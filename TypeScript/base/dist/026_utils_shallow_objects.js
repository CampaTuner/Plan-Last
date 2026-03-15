"use strict";
// TS Utilities
const patch10 = {
    name: 'Rounak'
};
const patch = {
    address: {
        line1: "line 1",
        city: "Kolkata",
        // town: "town"
    }
};
const userAllPatch11 = {
    id: "u2",
    name: "User Two",
    email: "user@two.com",
    address: {
        line1: "line 1",
        city: "Kolkata",
    }
};
const readonlyUser = {
    id: "u3",
    name: "User three",
    address: {
        line1: "line 1",
        city: "Kolkata",
    }
};
const publicUser = {
    id: 'u5',
    name: 'user5',
    // email : '' 
};
const omitUserN10 = {
    id: "u6",
    name: "user 6",
    address: {
        line1: "line 1",
        city: "Kolkata",
    },
    // email : ""
};
// Equivalent to:
// {
//     admin: string[];
//     user: string[];
//     guest: string[];
// }
// example 2
const permissions = {
    admin: ['read', 'write', 'execute'],
    user: ['read', 'write'],
    guest: ['read']
};
const dirN10 = {
    admin: {
        id: "u6",
        name: "user 6",
        address: {
            line1: "line 1",
            city: "Kolkata",
        },
    },
    user: {
        id: "u7",
        name: "user 7",
        address: {
            line1: "line 1",
            city: "Kolkata",
        },
    },
    editor: {
        id: "u8",
        name: "user 8",
        address: {
            line1: "line 1",
            city: "Kolkata",
        },
    },
};
