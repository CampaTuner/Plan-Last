import type { ReactElement } from "react";


type GreetProps = {
    name ?: string;
    shout ?: boolean;
}

export function GreetA({name="Guest", shout=false}:GreetProps){
    const text = shout ? name.toLowerCase() : name
    return <p>Hii {text}</p>
}

export function GreetB(props:GreetProps){
    const name = props.name ?? 'Guest'
    const shout = props.shout ?? false

    const text = shout ? name.toLowerCase() : name
    return <p>Hii {text}</p>
}

