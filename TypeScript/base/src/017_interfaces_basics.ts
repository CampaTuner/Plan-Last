// interface -> named shape for objects

interface User333 {
    id: number;
    name: string;
    email?: string;
    readonly createdAt: Date
}

const user333: User333 = { id: 1, name: "User 3", createdAt: new Date() }

interface Admin333 extends User333 {
    permissions: string[]
}

const admin333: Admin333 = {
    id: 1,
    name: "Admin 3",
    createdAt: new Date(),
    permissions: [""]
}

interface WithMeta {
    meta: {
        active: boolean
    }
}

interface AdminWithMeta extends Admin333, WithMeta { }

const adminWithMeta333: AdminWithMeta = {
    id: 1,
    name: "Admin 3",
    createdAt: new Date(),
    permissions: [""],
    meta: {
        active: false
    }
}