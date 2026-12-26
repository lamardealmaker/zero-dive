# Installing this fork on a Mac

This fork already contains the project's macOS implementation. The original README and installer reference the upstream repository. Use this fork-specific entry point to install this repository instead:

```bash
curl -fsSL https://raw.githubusercontent.com/lamardealmaker/zero-dive/main/mac/install-fork.sh -o /tmp/zerodive-install-fork.sh
# Review the downloaded script before running it.
bash /tmp/zerodive-install-fork.sh
```

The repository must be publicly downloadable for these commands to work. For a private repository, download an authenticated checkout and run `bash mac/install.sh` inside it instead. Never embed a GitHub access token in a public installation URL.

The fork entry point downloads this repository, then runs the existing Mac installer locally. It defaults to `~/ZeroDive` and reuses the existing installer's app creation and dependency setup. Existing `.env` settings are not intentionally removed. Re-running downloads the selected branch again, so back up local source edits first. Close ZeroDive before updating. This is a source installer, not a signed, notarized release package.

Requirements documented by the project: macOS 14+ on Apple silicon or macOS 13+ on Intel. Follow `docs/mac.md` to grant Accessibility, Screen Recording, and microphone permissions and configure a model provider.

## Acceptance checks on each MacBook

- Launch ZeroDive from Applications.
- Confirm microphone input and a typed request work.
- Open Calculator and test clicking and typing.
- Verify screen capture with the intended permissions.
- Verify Stop/Escape interrupts automation.
- Check that sensitive actions still request approval.
- Test Retina scaling and external displays if used.
- Restart the app and confirm settings persist.

These checks require real Mac hardware; adding this installer does not establish that they pass.

## iPhone / iPad status

This change does not add an iOS app or remote-control server. The intended next feature is a phone companion that sends requests to a paired Mac and receives progress and approval requests. Before enabling remote execution, implement authenticated pairing, encrypted connectivity, device revocation, task ownership, cancellation, and approval handling that preserves the desktop agent's safety checks. Do not expose an unauthenticated agent endpoint to the internet.
