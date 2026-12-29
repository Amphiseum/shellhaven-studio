import { getCurrentWindow } from "@tauri-apps/api/window";

export function onWindowClose(canClose: () => boolean): Promise<() => void> {
    return getCurrentWindow().onCloseRequested((event) => {
        if (!canClose()) event.preventDefault();
    });
}
