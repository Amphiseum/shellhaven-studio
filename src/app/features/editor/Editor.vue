<script setup lang="ts">
import { handleKeybinds } from "../../core/keybinds";
import { isDirty, openedFile } from "../../core/openedFile";
import { editorKeybinds } from "./editorKeybinds";

function onInput(event: Event) {
    const textarea = event.target as HTMLTextAreaElement;
    if (!openedFile.value || !textarea.isConnected) return;
    openedFile.value.text = textarea.value;
}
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
            >
                {{ openedFile.openError || openedFile.saveError }}
            </p>
            <textarea
                v-if="!openedFile.openError"
                :value="openedFile.text"
                spellcheck="false"
                @input="onInput"
                @keydown="handleKeybinds($event, editorKeybinds)"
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
