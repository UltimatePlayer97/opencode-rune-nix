# opencode-rune-flake

Unofficial nix flake for [OpenCode (Rune)](https://github.com/anomalyco/opencode-rune),
the native Rust/GPU OpenCode desktop client.

Supports: `x86_64-linux`, `aarch64-linux`.

## Requirements

- Nix with flakes enabled
- GPU with Vulkan (`hardware.graphics.enable = true` on NixOS)

## Run without installing

```
nix run github:UltimatePlayer97/opencode-rune-nix
```

## Install

### Profile

```
nix profile install github:UltimatePlayer97/opencode-rune-nix
```

### NixOS / Home Manager flake

```nix
{
  inputs.opencode-rune.url = "github:UltimatePlayer97/opencode-rune-nix";

  # NixOS
  environment.systemPackages = [
    inputs.opencode-rune.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  # Home Manager
  home.packages = [
    inputs.opencode-rune.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
```

### Overlay

```nix
nixpkgs.overlays = [ inputs.opencode-rune.overlays.default ];
environment.systemPackages = [ pkgs.opencode-rune ];
```
