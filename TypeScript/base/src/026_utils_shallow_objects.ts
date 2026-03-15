// TS Utilities

// partial<T> -> make all the top level fields optional

type AddressN8 = {
    line1: string,
    city: string
}

type User10 = {
    id: string;
    name: string;
    email?: string;
    address: AddressN8
}

type UserPatch10 = Partial<User10>
const patch10: UserPatch10 = {
    name: 'Rounak'
}
const patch: UserPatch10 = {
    address: {
        line1: "line 1",
        city: "Kolkata",
        // town: "town"
    }
}


// Required<T>
type UserAllRequiredNN10 = Required<User10>
const userAllPatch11: UserAllRequiredNN10 = {
    id: "u2",
    name: "User Two",
    email: "user@two.com",
    address: {
        line1: "line 1",
        city: "Kolkata",
    }
}

// Readonly<T>
type ReadonlyUserN10 = Readonly<User10>
const readonlyUser: ReadonlyUserN10 = {
    id: "u3",
    name: "User three",
    address: {
        line1: "line 1",
        city: "Kolkata",
    }
}
// readonlyUser.name = "Rounak"


// Pick<T, K> -> keep only some/mentioned keys

type PublicUserN10 = Pick<User10, "id" | "name">
const publicUser: PublicUserN10 = {
    id: 'u5',
    name: 'user5',
    // email : '' 
}

// Omit<T, K> - remove some/mentioned keys
type UserWithoutEmailN10 = Omit<User10, 'email'>
const omitUserN10: UserWithoutEmailN10 = {
    id: "u6",
    name: "user 6",
    address: {
        line1: "line 1",
        city: "Kolkata",
    },
    // email : ""
}

// Record<K, V>

// example 1

type UserRole = "admin" | "user" | "guest";
type UserPermissions = Record<UserRole, string[]>;
// Equivalent to:
// {
//     admin: string[];
//     user: string[];
//     guest: string[];
// }

// example 2
const permissions: UserPermissions = {
    admin: ['read', 'write', 'execute'],
    user: ['read', 'write'],
    guest: ['read']
}

type RoleK = 'admin' | 'user' | 'editor'

type RoleCheck = Record<RoleK, User10>

const dirN10: RoleCheck = {
    admin: {
        id: "u6",
        name: "user 6",
        address: {
            line1: "line 1",
            city: "Kolkata",
        },
    },
    user: {
        id: "u7",
        name: "user 7",
        address: {
            line1: "line 1",
            city: "Kolkata",
        },
    },
    editor: {
        id: "u8",
        name: "user 8",
        address: {
            line1: "line 1",
            city: "Kolkata",
        },
    },
}


