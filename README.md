> [!NOTE]
> Early release, report anything weird!

---

# xcode-hackatime

WakaTime time tracking for Xcode - with accurate `lineno`, `cursorpos`, file
path, and write detection in every heartbeat.

Works with wakatime.com, [Hackatime](https://hackatime.hackclub.com), or any
WakaTime-compatible backend (whatever `~/.wakatime.cfg` points at).

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/hackclub/xcode-hackatime/main/install.sh | bash
```

`install` downloads `wakatime-cli` automatically if missing and warns if
`~/.wakatime.cfg` has no `api_key` (Hackatime's setup at
https://hackatime.hackclub.com writes it for you).

Building from source instead:

```sh
swift build -c release
.build/release/xcode-hackatime install
```

Then grant permission once. An onboarding window walks you through it, and
that's it!

- **macOS 27.3 and later:** in **System Settings -> Privacy & Security ->
  System & App Protection Override**, click **+**, pick `xcode-hackatime`, click
  **Choose Apps**, add Xcode and change **Ask First** to **Always**. You can
  ignore the warnings about your data: macOS shows them for every app that asks
  for this, and picking only Xcode keeps `xcode-hackatime` out of your other
  apps.
- **Earlier versions:** turn on `xcode-hackatime` in **System Settings ->
  Privacy & Security -> Accessibility** (**Device Control and Data Access** on
  macOS 27.0 to 27.2).

If you already granted permission before updating to macOS 27.3, it still works.

## Commands

| Command | Description |
|---|---|
| `install` | Copy binary to `~/.wakatime`, register launchd agent, start |
| `uninstall` | Stop and remove the agent |
| `status` | launchd state + recent log lines |
| `doctor` | Check every link in the tracking chain, with a fix per failure |
| `probe` | Dump Xcode's Accessibility state (diagnostics) |
| `run` | Run in the foreground (what launchd invokes) |
| `version` | Print the version |

Logs live in the unified log (`status` prints the tail, or stream with
Console.app); `~/.wakatime/xcode-hackatime.log` holds crash traces only.

How it works, and why it works that way: [DESIGN.md](DESIGN.md).
