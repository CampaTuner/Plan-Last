import { useState, type ChangeEvent, type FormEvent, type KeyboardEvent, type MouseEvent } from "react"


export function FormExample() {

    const [name, setName] = useState('')
    const [color, setColor] = useState('red')

    function handleNameOnchange(event: ChangeEvent<HTMLInputElement>) {
        setName(event.currentTarget.value)
    }
    function handleColorChange(event: ChangeEvent<HTMLSelectElement>) {
        setColor(event.target.value)
    }

    function handleButtonClick(event: MouseEvent<HTMLButtonElement>) {
        event.preventDefault()

    }
    function handleKeyDown(event: KeyboardEvent<HTMLInputElement>) {
        if (event.key === 'Enter') {
            alert('you presses Enter')
        }
    }
    function handleFinalFormSubmit(event: FormEvent<HTMLFormElement>) {
        event.preventDefault()
        // submit the form
    }



    return (
        <form onSubmit={handleFinalFormSubmit}>
            <input
                type="text"
                value={name}
                placeholder="Enter your name"
                onChange={handleNameOnchange}
                onKeyDown={handleKeyDown}
            />
            <select value={color} onChange={handleColorChange} >
                <option value="red">Red</option>
            </select>
            <button type="submit" onClick={handleButtonClick}>Click</button>
        </form>
    )
}