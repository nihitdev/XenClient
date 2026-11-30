# XenClient on Nix

From the XenClient checkout, run `nix run .#xenclient` or build it with `nix build .#xenclient`.
The flake also exposes `xenclient-unwrapped` for custom runtime environments and
`xenclient-debug` for debugging.

The wrapper accepts `msaClientID` for an approved Microsoft client ID and `jdks`
to specify Java installations. See the [main README](../README.md) for service configuration.

A NixOS flake can consume the package from a local checkout.

```nix
{
  inputs.xenclient.url = "path:./XenClient";

  outputs = { self, nixpkgs, xenclient, ... }: {
    nixosConfigurations.example = nixpkgs.lib.nixosSystem {
      modules = [
        ({ pkgs, ... }: {
          environment.systemPackages = [ xenclient.packages.${pkgs.system}.xenclient ];
        })
      ];
    };
  };
}
```

To use your system's package set, add `xenclient.overlays.default` to
`nixpkgs.overlays` and install `pkgs.xenclient`.

## Wrapper options

- `additionalLibs` and `additionalPrograms` add libraries and programs to the runtime environment.
- `controllerSupport`, `gamemodeSupport`, and `textToSpeechSupport` control the corresponding Linux integrations.
- `jdks` supplies Java runtimes through `XENCLIENT_JAVA_PATHS`.
- `msaClientID` supplies a Microsoft application client ID at build time.
