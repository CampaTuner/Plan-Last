import type React from "react";

const VARIENTS = ['primary', 'secondary', 'ghost'] as const
type Varients = (typeof VARIENTS)[number]

type BadgeProps = {
    label: string;
    varient?: Varients
}

export function Badge({ label, varient = "primary" }: BadgeProps) {
    const styles: Record<Varients, React.CSSProperties> = {
        ghost: {
            backgroundColor: 'gray',
            color: "white"
        },
        primary: {
            backgroundColor: 'blue',
            color: "white"
        },
        secondary: {
            backgroundColor: 'green',
            color: "white"
        }
    }
    return <span style={styles[varient]}>{label}</span>;
}

// 4:30:00