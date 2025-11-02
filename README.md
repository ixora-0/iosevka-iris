[![Build](https://github.com/ixora-0/iosevka-iris/actions/workflows/build-and-cache.yml/badge.svg)](https://github.com/ixora-0/iosevka-iris/actions/workflows/build-and-cache.yml)

# Iosevka Iris

A custom build of the [Iosevka](https://github.com/be5invis/Iosevka) typeface, called "Iris". This font is packaged as a Nix flake.

## About

Iosevka is a highly customizable, open-source programming font. This repository contains a custom build plan, based on JetBrains Mono with curly styles.

## Installation

### On NixOS (via flake)

Add to your system flake:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    iosevka-iris = {
      url = "github:ixora-0/iosevka-iris";
      # inputs.nixpkgs.follows = "nixpkgs";  # See warning
    };
  };

  outputs = { nixpkgs, iosevka-iris, ... }: {
    nixosConfigurations.your-hostname = nixpkgs.lib.nixosSystem {
      modules = [
        {
          fonts.packages = [
            iosevka-iris.packages.x86_64-linux.default
          ];
        }
      ];
    };
  };
}
```

### With Home Manager

Add to your Home Manager flake:

```nix
{
  inputs = {
    iosevka-iris = {
      url = "github:ixora-0/iosevka-iris";
      # inputs.nixpkgs.follows = "nixpkgs";  # See warning
    };
  };

  outputs = { home-manager, iosevka-iris, ... }: {
    homeConfigurations."username" = home-manager.lib.homeManagerConfiguration {
      modules = [
        {
          home.packages = [
            iosevka-iris.packages.x86_64-linux.default
          ];
        }
      ];
    };
  };
}
```

> [!WARNING]
> Warning: Shouldn't use `inputs.nixpkgs.follows = "nixpkgs"` with the cache server. Since you're telling the flake to use your system's nixpkgs version instead of its own. This can create different store path, and will not pull from cache server.

### Direct Installation

```bash
# Build and install
nix profile install github:ixora-0/iosevka-iris

# Or just build to check it out
nix build github:ixora-0/iosevka-iris
```

## Building from Source

If you want to build the font yourself without using the binary cache:

```bash
# Clone the repository
git clone https://github.com/ixora-0/iosevka-iris.git
cd iosevka-iris

# Build
nix build

# The font files will be in ./result/share/fonts/
```

**Note**: Building from source can take 10-30 minutes depending on your hardware.

## Using the Binary Cache

To avoid building the font locally, you can use the pre-built binary cache:

1. **Get an access token**: (Cache server is private for now)

2. **Configure authentication**: Create a netrc file with your token:
   ```bash
   mkdir -p ~/.config/nix
   cat > ~/.config/nix/netrc << EOF
   machine attic.ixora-0.dev
   password YOUR_TOKEN_HERE
   EOF
   chmod 600 ~/.config/nix/netrc
   ```

3. **Configure Nix** (NixOS users add to `configuration.nix`, others use `~/.config/nix/nix.conf`):
   ```nix
   nix.settings = {
     substituters = [ "https://attic.ixora-0.dev/fonts" ];
     trusted-public-keys = [ "fonts:NSQhVo8Wc9qzPdKiXrufZ9qW+MKv6j1JMfSNES0VY0o=" ];
     netrc-file = "/home/username/.config/nix/netrc";
   };
   ```

For more info, see [attic docs](https://docs.attic.rs) and the [nix wiki](https://nixos.wiki/wiki/Binary_Cache).

## Customization

The font configuration is defined in `private-build-plans.toml`. To customize, edit the file with desired settings. See the [Iosevka Customizer](https://typeof.net/Iosevka/customizer) for available options.

## License

- **This Repository**: MIT License
- **Iosevka Font**: SIL Open Font License 1.1

## Credits

- [Iosevka](https://github.com/be5invis/Iosevka) by Belleve Invis
- Packaged with [Nix](https://nixos.org/)
- Cached with [Attic](https://github.com/zhaofengli/attic)
