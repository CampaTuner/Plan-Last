import type { ComponentProps, CSSProperties } from "react";



// reuse 
type ButtonBaseProps = ComponentProps<'button'>
type ButtonProps = ButtonBaseProps & { varient?: 'primary' | 'secondary' }

export function Button({ varient = "primary", style, ...rest }: ButtonProps) {
    const base: CSSProperties = { padding: '10px' }
    return <button
        style={{ ...base, ...style }}
        {...rest} />
}
