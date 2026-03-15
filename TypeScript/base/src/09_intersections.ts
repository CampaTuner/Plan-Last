// value must be everything from A and from B
type Inter1 = { id: string };
type Inter2 = { createdAt: Date };


type Entity = Inter1 & Inter2; // must have both id and createdAt
const e: Entity = { id: "e1", createdAt: new Date() }

// homwork -> create 2 types(email & name)


type NumberHolderUnique = { a: number }
type StringHolderUnique = { a: string }
// intersection conflicting property type

// type NumberStringMix = NumberHolderUnique & StringHolderUnique;
// const bad: NumberStringMix = { a: 123 }


type Product = { id: string, title: string }
type Priced = { price: number }

type PricedProduct = Product & Priced;