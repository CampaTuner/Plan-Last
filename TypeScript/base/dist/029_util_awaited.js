"use strict";
// Promise<T>
// nested Promise<Promise<T>>
// Thenables -> .then
async function fetchCount() {
    return 42;
}
async function getData() {
    return Promise.all([
        Promise.resolve(1),
        Promise.resolve("x")
    ]);
}
// ---------------------------------------------
const first = () => {
    // return Promise.resolve("Hello");
    return new Promise((resolve) => {
        resolve("Hello");
    });
};
async function main() {
    const res = await first();
    console.log(res);
}
// Generic function that can fetch any type with an id
const fetchUserById = async (id) => {
    try {
        const response = await fetch(`https://dummyjson.com/users/${id}`);
        if (!response.ok) {
            throw new Error("User not found");
        }
        const data = await response.json();
        return data;
    }
    catch (error) {
        console.error("Error fetching user:", error);
        throw error;
    }
};
async function main23() {
    try {
        // Call with explicit User type
        const user = await fetchUserById(1);
        console.log(user);
    }
    catch (error) {
        console.error("Failed to fetch user:", error);
    }
}
// main23();
// -------------------------------------
// Library code you don't control
function getDataFromLibrary() {
    // Some third-party code
    return Promise.resolve({ id: 1, name: "John" });
}
// { id: number, name: string } ✅ Unwrapped!
// Now you can use it for non-promise variables
const staticData = { id: 2, name: "Jane" }; // ✅ Works
console.log(staticData);
