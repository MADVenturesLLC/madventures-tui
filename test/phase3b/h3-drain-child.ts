import { observeDrain } from "./h3-close-active";

if (import.meta.main) process.stdout.write(JSON.stringify(await observeDrain("settled")));
