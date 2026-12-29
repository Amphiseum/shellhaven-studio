import type { Keybind } from "./core/keybinds";
import { saveFile } from "./core/openedFile";

export const globalKeybinds: readonly Keybind[] = [
    { key: "s", ctrl: true, run: saveFile },
];
