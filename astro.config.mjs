import vue from "@astrojs/vue";
import { defineConfig } from "astro/config";

export default defineConfig({
    integrations: [vue()],
    server:       { port: 1420 },
    vite:         {
        server: { watch: { ignored: ["**/src-tauri/**", "**/target/**"] } },
    },
});
