<script setup lang="ts">
import { onUnmounted } from "vue";
import { onWindowClose } from "../platform/tauri/window";
import { confirmDiscard } from "./core/openedFile";
import Editor from "./features/editor/Editor.vue";
import FileTree from "./features/file-tree/FileTree.vue";

const stopListening = onWindowClose(confirmDiscard);
onUnmounted(async () => (await stopListening)());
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
