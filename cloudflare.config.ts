import { defineConfig } from "cf/config";

export default defineConfig({
  accountId: "7b17d51a4acbe9aa87d8e0fedcde097d",
  worker: {
    name: "ryanjulian-me",
    compatibilityDate: "2026-12-30",
    domains: ["ryanjulian.me"],
    workersDev: true,
    previewUrls: true,
    observability: {
      enabled: true,
      traces: {
        enabled: true,
      },
    },
  },
});
