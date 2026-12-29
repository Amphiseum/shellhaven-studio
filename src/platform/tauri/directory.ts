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

export function readFile(path: string): Promise<string> {
    return invoke("read_file", { path });
}

export function writeFile(path: string, contents: string): Promise<void> {
    return invoke("write_file", { path, contents });
}
