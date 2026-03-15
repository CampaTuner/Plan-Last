

// email ? :string; -> email may be absent, if present it will be string
//  it is not same as email : string | undefined

type User = {
    id: string; // required
    name: string;
    email?: string; // optional
    readonly createdAt: Date; // can not be reassigned
}

const user1: User = {
    id: "u1",
    name: "Rounak",
    createdAt: new Date()
}
const user2: User = {
    id: "u2",
    name: "John",
    email: 'john@gmail.com',
    createdAt: new Date()
}

// user1.createdAt = new Date(); 

type User2 = { email?: string }
type User3 = { email: string | undefined }

// index signature
type Count = { [k: string]: number }
type Count1 = Record<"likes" | "views" | "shares", number>

const c1: Count = { whatever: 1 }
const c2: Count1 = { likes: 1, shares: 2, views: 4 }
