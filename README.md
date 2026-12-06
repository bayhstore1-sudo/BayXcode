# BayXcode

Desktop AI coding agent — Windows build. BayXcode is a rebranded, customized build of
[opencode](https://github.com/sst/opencode) desktop.

## Download

Grab the latest installer from the **[Releases](../../releases/latest)** page:

- `BayXcode-Setup.exe`

Run it — no admin rights needed, it installs to `%LOCALAPPDATA%\Programs\BayXcode`.
A Desktop shortcut and Start Menu entry are created automatically.

## First run / setup

On first install BayXcode writes a starter config to:

```
%USERPROFILE%\.config\opencode\opencode.json
```

(the installer never overwrites an existing file there). The starter config has three
free providers wired up — **Google Gemini**, **OpenRouter** and **Groq** — each waiting
for your own API key.

### Get a free key and paste it

1. Sign up for one of these (free, no credit card):

   | Provider | Where to get a free key | Base URL |
   |---|---|---|
   | Google Gemini | <https://aistudio.google.com/apikey> | `https://generativelanguage.googleapis.com/v1beta/openai/` |
   | OpenRouter | <https://openrouter.ai/settings/keys> | `https://openrouter.ai/api/v1` |
   | Groq | <https://console.groq.com/keys> | `https://api.groq.com/openai/v1` |

2. Open `%USERPROFILE%\.config\opencode\opencode.json` and replace the matching
   `PASTE-YOUR-...-KEY-HERE` with your key.

3. Restart BayXcode. Pick the provider's model in the model picker and chat.

Point it at any other OpenAI-compatible server by editing that same file:

```json
{
  "model": "myprovider/some-model",
  "provider": {
    "myprovider": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "My Provider",
      "options": { "baseURL": "https://.../v1", "apiKey": "..." },
      "models": { "some-model": { "name": "Some Model" } }
    }
  }
}
```

Notes:

- The built-in `opencode/*-free` models need an opencode account / OpenCode Go
  subscription — they are **not** usable anonymously. Use your own free key above.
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
