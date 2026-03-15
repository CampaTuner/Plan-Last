function greetPersonalOptional(name?: string): string {
    const upperRes = name ? name?.toUpperCase() : 'Guest'
    return `Hello ${upperRes}`
}

// console.log(greetPersonalOptional('Rounak'));
// console.log(greetPersonalOptional());


function greetPersonalDefault(name: string = "Guest"): string {
    return `Hello ${name?.toUpperCase()}`
}
// console.log(greetPersonalDefault('Rounak'));
// console.log(greetPersonalDefault());


function connect(host: string, port?: number, secure?: boolean): string {
    const p = port ?? 80
    const s = secure ?? false

    return `connect ${host}:${port} ${secure}`
}

console.log(connect("localhost", 5173, false));
