

// Exclude<U, V> -> remove from U those member assinable to V
// Extract<U, V> -> Keep from U those members assinable to V
// Nonnullable


type EventType1 = "click" | "submit" | "hover" | "keydown" | "keyup";
type EventType2 = Exclude<EventType1, "keydown">

function handleEvent1(e: EventType2) {
    console.log(e);
}

handleEvent1('click') // keydown is not allowed

type ActionN1 = "create" | "update" | "delete" | "read"
type ActionN2 = Extract<ActionN1, 'create' | "update" | "delete">

function handleEvent2(e: ActionN2) {
    console.log(e);
}
handleEvent2('delete') // read is not allowed


type MaybeNumber = number | null | undefined
type CleanNumber = NonNullable<MaybeNumber>

function sqFunction(num: CleanNumber) {
    return num * 2
}
sqFunction(12)

interface UserR10 {
    id: number;
    name: string;
    password: string;
    email: string | null;
}

type SafeUser = {
    [K in keyof UserR10]: NonNullable<UserR10[K]>;
};

const newUser: SafeUser = {
    id: 3,
    name: "Rounak",
    password: "pass",
    email: "rounakbasak12@gmail.com"
};








