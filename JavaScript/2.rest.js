function sum(name, ...args) {
    let sum = 0;
    // for (let i in arguments) {
    //     sum += arguments[i]
    // }

    for (let i in args) {
        sum += args[i]
    }
    

    console.log(sum);
}


sum("Rounak Basak", 10, 23, 34)