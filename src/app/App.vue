<script setup lang="ts">
import { onMounted, onUnmounted } from "vue";
import { onWindowClose } from "../platform/tauri/window";
import { handleKeybinds } from "./core/keybinds";
import { confirmDiscard } from "./core/openedFile";
import Editor from "./features/editor/Editor.vue";
import FileTree from "./features/file-tree/FileTree.vue";
import { globalKeybinds } from "./globalKeybinds";

const stopListening = onWindowClose(confirmDiscard);
onUnmounted(async () => (await stopListening)());

function onGlobalKeydown(event: KeyboardEvent) {
    handleKeybinds(event, globalKeybinds);
}

onMounted(() => window.addEventListener("keydown", onGlobalKeydown));
onUnmounted(() => window.removeEventListener("keydown", onGlobalKeydown));
</script>

<template>
    <main class="layout">
        <FileTree />
        <Editor />
    </main>
</template>

<style>
body {
    margin: 0;
    overflow: hidden;
}
</style>

<style scoped>
.layout {
    display: flex;
    height: 100vh;
}
</style>
