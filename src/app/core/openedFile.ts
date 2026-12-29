import { ref } from "vue";
import { readFile, writeFile } from "../../platform/tauri/directory";

interface OpenedFile {
    path:       string;
    text:       string;
    savedText:  string;
    lineEnding: "\n" | "\r\n"; //this is needed because textareas only use \n
    openError:  string; //this should be good for when files become tabs
    saveError:  string;
}

export const openedFile = ref<OpenedFile | null>(null);

export function isDirty(file: OpenedFile): boolean {
    return file.text !== file.savedText;
}

export function confirmDiscard(): boolean {
    return (
        !openedFile.value
        || !isDirty(openedFile.value)
        || window.confirm("You didnt save yet. Are you sure?")
    );
}

export async function openFile(path: string): Promise<void> {
    const file: OpenedFile = {
        path,
        text:       "",
        savedText:  "",
        lineEnding: "\n",
        openError:  "",
        saveError:  "",
    };

    try {
        const contents = await readFile(path);
        file.text = contents.replaceAll("\r\n", "\n");
        file.savedText = file.text;
        file.lineEnding = contents.includes("\r\n") ? "\r\n" : "\n";
    } catch (error) {
        file.openError = `Cannot open ${path}: ${error}`;
    }

    if (confirmDiscard()) openedFile.value = file;
}

export async function saveFile(): Promise<void> {
    const file = openedFile.value;
    if (!file || !isDirty(file)) return;

    try {
        await writeFile(file.path, file.text.replaceAll("\n", file.lineEnding));
        file.savedText = file.text;
        file.saveError = "";
    } catch (error) {
        file.saveError = `Cannot save ${file.path}: ${error}`;
    }
}
