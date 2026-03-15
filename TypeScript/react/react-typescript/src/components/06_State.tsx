import { useState } from "react"


export function Counter() {
    const [count, setCount] = useState<number>(0) // inferred as a number
    return <div>
        {count}
    </div>
};

function heavyDefault(): number {
    return 100
}

// idle, loading, success, error
type LoadState = { status: 'idle' }
    | { status: 'loading' }
    | { status: 'success', data: string }
    | { status: 'error', message: string }


type User = {
    name: string
}
export function LoaderDemo() {
    const [state, setState] = useState<LoadState>({ status: "idle" })
    const [n, setN] = useState<number>(() => heavyDefault())

    // const [user, setUser] = useState(null) // bad
    const [user, setUser] = useState<User | null>(null)

    async function fetchData() {
        setState({ status: 'loading' })

        // mock api Call

        setState({ status: "success", data: "fetched" })

        // catch

        setState({ status: "error", message: "error!" })
    }

    return <div>Loader</div>
}


