import type { KnipConfig } from "knip";

const config: KnipConfig = {
    entry:              [
        "src/pages/**/*.{astro,ts}",
        "src/content/config.ts",
        "src/app/AppRoot.vue",
        "src/app/registry.ts",
        "src/app/features/*/manifest.ts",
        "src/app/features/*/index.ts",
    ],
    project:            ["src/**/*.{ts,vue,astro}"],
    ignore:             [
        "public/**",
        "dist/**",
        "target/**",
        "src-tauri/**",
        ".devenv/**",
        ".direnv/**",
        "global.d.ts",
    ],
    ignoreDependencies: ["@huggingface/prettier-plugin-vertical-align"],
};

export default config;
