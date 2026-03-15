

// interface -> best for object shapes that you expect to extend
// support declaration mergin (can redeclare) 
// types -> more general -> objects, unions, intersection, function
// can no be reopened -> no merging

interface Box1 {
    width: number
}
interface Box1 {
    height: number
}


const boxDemo: Box1 = { width: 10, height: 30 }



type Bag = { size: number }
// type Bag = { color: string }
// cann't redeclare type alias name

