"use strict";
function greetPersonalOptional(name) {
    const upperRes = name ? name?.toUpperCase() : 'Guest';
    return `Hello ${upperRes}`;
}
// console.log(greetPersonalOptional('Rounak'));
// console.log(greetPersonalOptional());
function greetPersonalDefault(name = "Guest") {
    return `Hello ${name?.toUpperCase()}`;
}
// console.log(greetPersonalDefault('Rounak'));
// console.log(greetPersonalDefault());
function connect(host, port, secure) {
    const p = port ?? 80;
    const s = secure ?? false;
    return `connect ${host}:${port} ${secure}`;
}
console.log(connect("localhost", 5173, false));
