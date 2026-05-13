## Install

### Determinate Nix (recommended)

```bash
curl -L https://install.determinate.systems/nix | sh -s -- install steam-deck
```

If you encounter the `Read-only file system (os error 30)` error, refer to the workaround described in this [issue](https://github.com/DeterminateSystems/nix-installer/issues/1602?utm_source=chatgpt.com). Here it is:

```bash
sudo umount -f -l /nix
sudo rm -rf /nix
sudo mkdir /nix
curl -L https://install.determinate.systems/nix | sh -s -- install steam-deck
```

### Apply flakes

```bash
nix run nixpkgs#home-manager -- switch --flake .
```

After the first run, `home-manager` CLI will be installed.
From now on, use

```bash
home-manager switch --flake .
```

or simply

```bash
just s
```
