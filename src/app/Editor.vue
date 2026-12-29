<script setup lang="ts">
import { ref } from "vue";
const text = ref("");
</script>

<template>
    <textarea
        v-model="text"
        aria-label="Editor"
        placeholder="editor"
        spellcheck="false"
    />
</template>

<style scoped>
textarea {
    box-sizing: border-box;
    flex: 1;
    padding: 12px;
    border: 0;
    outline: 0;
    background: transparent;
}
</style>
