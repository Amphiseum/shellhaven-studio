import type { Keybind } from "../../core/keybinds";

const undo = () => document.execCommand("undo");
const redo = () => document.execCommand("redo");

export const editorKeybinds: readonly Keybind[] = [
    { key: "z", ctrl: true, allowRepeat: true, run: undo },
    { key: "z", ctrl: true, shift: true, allowRepeat: true, run: redo },
    { key: "y", ctrl: true, allowRepeat: true, run: redo },
];
