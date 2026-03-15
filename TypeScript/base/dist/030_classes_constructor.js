"use strict";
class UserN5 {
    id; // public
    name; // public
    email; // public
    createdAt = new Date(); // init at declaration
    constructor(id, name, email) {
        // assign all required filds here
        this.id = id;
        this.name = name;
        if (email)
            this.email = email;
    }
}
const result4 = new UserN5('u1', "Rounak");
const result5 = new UserN5('u2', "Johny", "johny@gmail.com");
// class Bad {
//     a: string;
//     constructor() {
//     }
// }
