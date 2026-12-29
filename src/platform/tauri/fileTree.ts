import { invoke } from "@tauri-apps/api/core";

export interface FileData {
    name:         string;
    path:         string;
    is_directory: boolean;
}

export function openedDirectory(): Promise<string | null> {
    return invoke("opened_directory");
}

export function listDirectory(path: string): Promise<FileData[]> {
    return invoke("list_directory", { path });
}
