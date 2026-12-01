
interface Job {
    id: string;
    name: string;
    user: string;
}

export interface ActiveJob extends Job {
    preview: string | null;
    progress: number | null;
    paused: boolean;
}
export interface PendingJob extends Job {
    preview: string | null;
}
export interface RecentJob extends Job {
    state: 'done' | 'failed' | 'cancelled';
    finished: string;
    reason: string | null;
    exitCode: number | null;
}
export type Controls = {
    release: boolean,
    pause: boolean;
    resume: boolean;
    cancel: boolean
}
export type Moves = {
    id: string,
    top: boolean,
    up: boolean,
    down: boolean
}

export type Queue = {
    hold: boolean;
    active: ActiveJob | null;
    pending: PendingJob[];
    recent: RecentJob[];
}

