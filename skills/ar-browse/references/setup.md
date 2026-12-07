# Browser connections

Start local QA with the project's installed Playwright and documented browser test command. Its test runner can launch the application through its configured webServer. For ad hoc automation without a project runner, a local Playwright MCP server can launch an isolated browser.

For OpenChamber backed by OpenCode, merge the relevant entries into the existing MCP configuration on the machine running the browser. Enable only the connection needed for the task. This example starts a local Playwright session by default and leaves the personal-profile connections optional.

```json
{
  "mcp": {
    "playwright-local": {
      "type": "local",
      "command": ["npx", "-y", "@playwright/mcp@latest", "--isolated"],
      "enabled": true
    },
    "playwright-profile": {
      "type": "local",
      "command": ["npx", "-y", "@playwright/mcp@latest", "--extension"],
      "enabled": false
    },
    "chrome-devtools-profile": {
      "type": "local",
      "command": ["npx", "-y", "chrome-devtools-mcp@latest", "--autoConnect"],
      "enabled": false
    }
  }
}
```

For signed-in navigation, install the official Playwright MCP Bridge extension in the intended Chrome or Edge profile. Enable the profile entry, reconnect the client, and approve the target in the extension. Verify by reading the title and origin of the requested tab. [Playwright MCP and extension setup](https://github.com/microsoft/playwright-mcp#browser-extension)

For network and trace diagnostics in an existing Chrome 144+ session, enable remote debugging in Chrome at `chrome://inspect/#remote-debugging`, enable the DevTools entry and approve Chrome's connection prompt. Select the requested page. To use a separate DevTools browser instead, omit `--autoConnect`. Use the tools actually advertised by that server version. [Chrome DevTools connection options](https://developer.chrome.com/docs/devtools/agents/get-started/configuration)

For another MCP client, register the same executable and argument list using its stdio server settings. Installing this skill supplies the instructions; the host supplies the browser connection.
