# BayXcode

Desktop AI coding agent — Windows build. BayXcode is a rebranded, customized build of
[opencode](https://github.com/sst/opencode) desktop.

## Download

Grab the latest installer from the **[Releases](../../releases/latest)** page:

- `BayXcode-Setup.exe`

Run it — no admin rights needed, it installs to `%LOCALAPPDATA%\Programs\BayXcode`.
A Desktop shortcut and Start Menu entry are created automatically.

## First run / setup

BayXcode ships without a bundled provider credential. It talks to an OpenAI-compatible
API endpoint, configured in:

```
%USERPROFILE%\.config\opencode\opencode.json
```

Example (`provider` block — point it at any OpenAI-compatible server):

```json
{
  "model": "freellmapi/auto",
  "provider": {
    "freellmapi": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "FreeLLMAPI",
      "options": {
        "baseURL": "http://127.0.0.1:31415/v1",
        "apiKey": "<your-api-key>"
      },
      "models": { "auto": { "name": "auto" } }
    }
  }
}
```

Notes:

- Both `opencode.json` and `opencode.jsonc` in `.config\opencode\` are loaded and merged.
  If a provider is defined in both, make sure `options` (especially `apiKey`) is set in the
  file that wins — otherwise requests go out unauthenticated and the server returns
  `401`, which the app reports as **"Invalid API key"**.
- This build does **not** read provider keys from `.local\share\opencode\auth.json`.
  The key must be present in the provider `options.apiKey`.

## Requirements

- Windows 10/11 x64.
- A reachable OpenAI-compatible API endpoint with a valid key.
- (Optional) [Tailscale](https://tailscale.com/) if you route to a private host.

## License

BayXcode is built on top of [opencode](https://github.com/sst/opencode), which is
MIT-licensed. See [LICENSE](LICENSE) for the upstream license and copyright notice.
All upstream copyright is retained. BayXcode is distributed under the same MIT terms.

This project is not affiliated with or endorsed by the opencode/sst project.

## Disclaimer

Provided as-is, no warranty. Some features modify model behavior; use responsibly and in
line with your provider's terms of service.
