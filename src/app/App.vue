<script setup lang="ts">
import Editor from "./Editor.vue";
import FileTree from "./FileTree.vue";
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
}
</style>

<style scoped>
.layout {
    display: flex;
    height: 100vh;
}
</style>
