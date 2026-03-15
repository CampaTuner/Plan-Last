import { useReducer, type Dispatch } from "react"

type CounterState = {
    count: number;
    step: number;
}
type ActionType =
    { type: 'INCREMENT' } |
    { type: "DECREMENT" } |
    { type: "RESET", to?: number }

function init(initialCount: number): CounterState {
    return { count: initialCount, step: 1 }
}

function counterReducer(state: CounterState, action: ActionType): CounterState {
    switch (action.type) {
        case 'INCREMENT':
            return { ...state, count: state.count + state.step }
        case 'DECREMENT':
            return { ...state, count: state.count - state.step }
        case 'RESET':
            return { ...state, count: action.to ?? 0 }
        default:
            return state
    }
}

export function TypedReducer({ initial = 0 }: { initial?: number }) {
    const [state, dispatch] = useReducer(counterReducer, initial, init)
    return (
        <div>
            {state.count}
            <button onClick={() => dispatch({ type: "INCREMENT" })}>incrememt</button>
            <button onClick={() => dispatch({ type: "DECREMENT" })}>decrememt</button>
            <button onClick={() => dispatch({ type: "RESET", to: 3 })}>reset</button>
        </div>
    )
}

type CounterDispatch = Dispatch<ActionType>
function SmallChild({ dispatch }: { dispatch: CounterDispatch }) {
    return <div>
        <button onClick={() => dispatch({ type: "INCREMENT" })}>incrememt</button>
    </div>
}