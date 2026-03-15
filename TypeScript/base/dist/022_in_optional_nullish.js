"use strict";
function describeUserExample(u) {
    if ('permissions' in u) {
        return `Admin ${u.permissions.join(', ')}`;
    }
    else {
        return `User ${u.expiresAt.toISOString()}`;
    }
}
console.log(describeUserExample({ role: 'Admin', permissions: ['A', 'B'] }));
console.log(describeUserExample({ role: 'User', expiresAt: new Date() }));
const P1N3 = { name: 'John' };
const P2N3 = { name: 'Ben', contact: { email: 'ben12@gmail.com' } };
// P1N3.contact.email // 'P1N3.contact' is possibly 'undefined'
const email1N3 = P1N3.contact?.email; // optional chaining
const email2N3 = P2N3.contact?.email; // optional chaining
// nullish operator 
// ?? -> uses the right hand default only when the left is null or undefined
// || -> uses the default when the left is any falsy value (0, "", null, undefined, NaN)
const countFromServerN3 = 0;
const levelFromServerN3 = "";
const aN3 = countFromServerN3 ?? 100; // keeps the 0
const bN3 = countFromServerN3 || 100; // keeps the 100
console.log(aN3, bN3);
// 2:40:40
