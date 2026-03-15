type InExample1 = { role: "Admin", permissions: string[] }
type InExample2 = { role: "User", expiresAt: Date }

type UserExample = InExample1 | InExample2

function describeUserExample(u: UserExample) {
    if ('permissions' in u) {
        return `Admin ${u.permissions.join(', ')}`
    } else {
        return `User ${u.expiresAt.toISOString()}`
    }
}
console.log(describeUserExample({ role: 'Admin', permissions: ['A', 'B'] }));
console.log(describeUserExample({ role: 'User', expiresAt: new Date() }));


// optional nullish -> avoid runtime crashes
// ?? and ||
// obj?.a

type ProfileN3 = {
    name: string,
    contact?: {
        email?: string
    }
}

const P1N3: ProfileN3 = { name: 'John' }
const P2N3: ProfileN3 = { name: 'Ben', contact: { email: 'ben12@gmail.com' } }

// P1N3.contact.email // 'P1N3.contact' is possibly 'undefined'
const email1N3 = P1N3.contact?.email // optional chaining
const email2N3 = P2N3.contact?.email // optional chaining


// nullish operator 
// ?? -> uses the right hand default only when the left is null or undefined
// || -> uses the default when the left is any falsy value (0, "", null, undefined, NaN)

const countFromServerN3: number | null = 0
const levelFromServerN3: string | undefined = ""

const aN3 = countFromServerN3 ?? 100 // keeps the 0 (store 100 if countFromServerN3 is null or undefined)
const bN3 = countFromServerN3 || 100 // keeps the 100
console.log(aN3, bN3);


// 2:40:40