export interface Keybind {
    key:          string;
    shift?:       boolean;
    ctrl?:        boolean;
    alt?:         boolean;
    allowRepeat?: boolean;
    run:          () => void;
}

function matches(event: KeyboardEvent, keybind: Keybind): boolean {
    return (
        (event.ctrlKey || event.metaKey) === (keybind.ctrl ?? false) //ctrl/cmd
        && event.altKey === (keybind.alt ?? false)
        && event.shiftKey === (keybind.shift ?? false)
        && event.key.toLowerCase() === keybind.key
    );
}

export function handleKeybinds(
    event: KeyboardEvent,
    keybinds: readonly Keybind[],
): void {
    const action = keybinds.find((keybind) => matches(event, keybind));
    if (!action) return;
    event.preventDefault();
    if (!event.repeat || action.allowRepeat) action.run();
}
