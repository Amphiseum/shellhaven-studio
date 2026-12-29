<script setup lang="ts">
import { onMounted, onUnmounted } from "vue";
import { isDirty, openedFile, saveFile } from "../../core/openedFile";

function onKeydown(event: KeyboardEvent) {
    const isSave =
        (event.ctrlKey || event.metaKey)
        && !event.shiftKey
        && !event.altKey
        && event.key.toLowerCase() === "s";
    if (!isSave) return;

    event.preventDefault();
    if (!event.repeat) saveFile();
}

function onEditorKeydown(event: KeyboardEvent) {
    if (!(event.ctrlKey || event.metaKey) || event.altKey) return;

    const key = event.key.toLowerCase();
    const isRedo = event.shiftKey ? key === "z" : key === "y";
    const isUndo = !event.shiftKey && key === "z";
    if (!isUndo && !isRedo) return;

    event.preventDefault();
    document.execCommand(isUndo ? "undo" : "redo");
}

function onInput(event: Event) {
    const textarea = event.target as HTMLTextAreaElement;
    if (!openedFile.value || !textarea.isConnected) return;
    openedFile.value.text = textarea.value;
}

onMounted(() => window.addEventListener("keydown", onKeydown));
onUnmounted(() => window.removeEventListener("keydown", onKeydown));
</script>

<template>
    <section class="editor">
        <template v-if="openedFile">
            <p>
                {{ openedFile.path.split("/").at(-1)
                }}{{ isDirty(openedFile) ? " *" : "" }}
            </p>
            <p
                v-if="openedFile.openError || openedFile.saveError"
                class="error"
                role="alert"
            >
                {{ openedFile.openError || openedFile.saveError }}
            </p>
            <textarea
                v-if="!openedFile.openError"
                :value="openedFile.text"
                spellcheck="false"
                @input="onInput"
                @keydown="onEditorKeydown"
            />
        </template>
    </section>
</template>

<style scoped>
.editor {
    display: flex;
    flex: 1;
    flex-direction: column;
    min-width: 0;
}

header,
p {
    margin: 0;
    font-size: 12px;
    overflow-wrap: anywhere;
}

.error {
    color: #ff0000;
}

textarea {
    box-sizing: border-box;
    flex: 1;
    padding: 12px;
    border: 0;
    outline: 0;
    background: transparent;
    font-family: monospace;
    resize: none;
}
</style>
