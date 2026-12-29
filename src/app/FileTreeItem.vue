<script setup lang="ts">
import { ref } from "vue";
import { listDirectory, type FileData } from "../platform/tauri/fileTree";

const props = defineProps<{ data: FileData }>();

const expanded = ref(false);
const children = ref<FileData[]>([]);

async function toggle() {
    expanded.value = !expanded.value;
    if (!expanded.value) return;
    children.value = await listDirectory(props.data.path);
}
</script>

<template>
    <div>
        <button
            v-if="data.is_directory"
            type="button"
            @click="toggle"
        >
            {{ expanded ? "v" : ">" }} {{ data.name }}
        </button>
        <span v-else>{{ data.name }}</span>

        <ul v-if="expanded">
            <FileTreeItem
                v-for="child in children"
                :key="child.path"
                :data="child"
            />
        </ul>
    </div>
</template>

<style scoped>
div {
    font-size: 13px;
    line-height: 1.25rem;
}

button {
    padding: 0;
    border: 0;
    background: transparent;
    font: inherit;
    color: inherit;
    cursor: pointer;
}

span,
ul {
    padding-left: 14px;
}
</style>
