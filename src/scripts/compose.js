// just inform the background script ... then we are done
console.log("CI: compose script loaded");
messenger.runtime.sendMessage({ msgType: "NEW_COMPOSE_TAB_READY" });
