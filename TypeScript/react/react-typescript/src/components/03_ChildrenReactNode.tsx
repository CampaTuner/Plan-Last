import type { PropsWithChildren, ReactNode } from "react";


type PannelProps = {
    title: string;
    children?: ReactNode
}

export function Pannel({ title, children }: PannelProps) {
    return (
        <section>
            <h1>{title}</h1>
            <div>
                {children ?? <em>No Children Present</em>}
            </div>
        </section>
    )
}

    interface RequiredChildrenProps extends PropsWithChildren {
        title: string;
        children: ReactNode
    }
    export function RequiredChildrenPannel({ title, children }: RequiredChildrenProps) {
        return (
            <section>
                <h1>{title}</h1>
                <div>
                    {children ?? <em>No Children Present</em>}
                </div>
            </section>
        )
    }