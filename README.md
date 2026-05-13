## 注意

该项目仅在 Wayland 会话中使用，非 Wayland 会话请勿使用。可通过

```bash
echo $XDG_SESSION_TYPE
```

判断当前会话类型。

## 安装

```bash
curl -L https://install.determinate.systems/nix | sh -s -- install steam-deck
```

如果出现 Read-only file system (os error 30) 错误，参考 [issue](https://github.com/DeterminateSystems/nix-installer/issues/1602) 中的方式解决：

```bash
sudo umount -f -l /nix
sudo rm -rf /nix
sudo mkdir /nix
curl -L https://install.determinate.systems/nix | sh -s -- install steam-deck
```

## 使用

初次运行

```bash
nix run nixpkgs#home-manager -- switch --flake .
```

初次运行后，`home-manager` CLI 已安装到系统，之后可以直接运行

```bash
home-manager switch --flake .
```

或者

```bash
just s
```
