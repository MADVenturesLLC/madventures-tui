import { observeInterruptedClose } from "./h3-interrupted-close";

if (import.meta.main) process.stdout.write(JSON.stringify(await observeInterruptedClose("completes")));
