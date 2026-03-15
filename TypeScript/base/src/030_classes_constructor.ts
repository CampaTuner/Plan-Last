


class UserN5 {
    id: string; // public
    name: string; // public
    email?: string; // public
    createdAt: Date = new Date() // init at declaration

    constructor(id: string, name: string, email?: string) {
        // assign all required filds here
        this.id = id
        this.name = name

        if (email) this.email = email
    }
}

const result4 = new UserN5('u1', "Rounak")
const result5 = new UserN5('u2', "Johny", "johny@gmail.com")

// class Bad {
//     a: string;
//     constructor() {

//     }
// }
