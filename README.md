![bootc-desktop-image logo](./assets/logo.png)

# bootc-desktop-image

a fedora image for my desktop

### Usage

This is a `bootc` image, meaning it's meant for live systems (or VMs) rather than container environments.

You can rebase to it from another `bootc` system with:

```bash
SRC=ghcr.io/givensuman/bootc-desktop-image
cosign verify --key cosign.pub "$SRC"
sudo bootc switch "$SRC"
```

```bash
chezmoi init givensuman/bootc-desktop-image \
	--apply \
	--recurse-submodules \
	--exclude=encrypted \
	--skip-secrets
```

![screenshot of live desktop](./assets/screenshot.png)

### See Also

[givensuman/bootc-nix-image](https://github.com/givensuman/bootc-nix-image)

[givensuman/bootc-akmods-image](https://github.com/givensuman/bootc-akmods-image)

### License

[MIT](./LICENSE)
