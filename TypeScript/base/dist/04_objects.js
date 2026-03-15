"use strict";
// email ? :string; -> email may be absent, if present it will be string
//  it is not same as email : string | undefined
const user1 = {
    id: "u1",
    name: "Rounak",
    createdAt: new Date()
};
const user2 = {
    id: "u2",
    name: "John",
    email: 'john@gmail.com',
    createdAt: new Date()
};
const c1 = { whatever: 1 };
const c2 = { likes: 1, shares: 2, views: 4 };
