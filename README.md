![bootc-desktop logo](./assets/logo.png)

# bootc-desktop

### Usage

This is a `bootc` image, meaning it's meant for live systems (or VMs) rather than container environments.

You can rebase to it from another `bootc` system with:

```bash
SRC=ghcr.io/givensuman/bootc-desktop
cosign verify --key cosign.pub "$SRC"
sudo bootc switch "$SRC"
```

```bash
chezmoi init givensuman/bootc-desktop \
	--apply \
	--recurse-submodules \
	--exclude=encrypted \
	--skip-secrets
```

![screenshot of live desktop](./assets/screenshot.png)

### See Also

[givensuman/bootc-nix](https://github.com/givensuman/bootc-nix)

[givensuman/bootc-akmods](https://github.com/givensuman/bootc-akmods)

### License

[MIT](./LICENSE)
