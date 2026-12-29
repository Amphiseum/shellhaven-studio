<script setup lang="ts">
import { onMounted, ref } from "vue";
import FileTreeItem from "./FileTreeItem.vue";

import {
    listDirectory,
    openedDirectory,
    type FileData,
} from "../../../platform/tauri/directory";

const children = ref<FileData[]>([]);

onMounted(async () => {
    const root = await openedDirectory();
    if (root) children.value = await listDirectory(root);
});
</script>

<template>
    <div class="file-tree">
        <h2>FILES</h2>
        <ul>
            <FileTreeItem
                v-for="file in children"
                :key="file.path"
                :data="file"
            />
        </ul>
    </div>
</template>

<style scoped>
.file-tree {
    display: flex;
    flex-direction: column;
    width: 240px;
    padding: 12px;
    background: #bababa;
}

h2 {
    margin: 0 0 12px;
    font-size: 12px;
}

ul {
    flex: 1;
    min-height: 0;
    margin: 0;
    padding: 0;
    overflow: auto;
}
</style>
