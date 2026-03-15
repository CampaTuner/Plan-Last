import { useRef, useState, type FormEvent } from "react"

function getString(fd: FormData, key: string): string | null {
    const result = fd.get(key)
    return typeof result == 'string' ? result : null
}
function getNumber(fd: FormData, key: string): number | null {
    const extractStringValueFirst = getString(fd, key)
    if (extractStringValueFirst === null) return null
    const convertToNumber = Number(extractStringValueFirst)

    return Number.isFinite(convertToNumber) ? convertToNumber : null
}

export function UncontrolledForm() {

    const formRef = useRef<HTMLFormElement | null>(null)
    const [value, setValue] = useState<string | undefined>(undefined)

    function handleFormSubmit(e: FormEvent<HTMLFormElement>) {

        e.preventDefault()
        const fd = new FormData(e.currentTarget)

        const extractName = getString(fd, 'name') ?? 'No Name'
        const extractAge = getNumber(fd, 'age') ?? 0

        console.log(extractAge, extractName);
    }

    return (
        <form onSubmit={handleFormSubmit} ref={formRef}>
            <input name="name" defaultValue={"Guest"} type="text" />
            <input type="number" name="age" defaultValue={"18"} min={0} />
            <button type="submit">Submit</button>
            <input type="text" value={value} />
        </form>
    )
}