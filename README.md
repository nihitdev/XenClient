# XenClient

<img src="program_info/io.github.xenclient.XenClient.svg" alt="XenClient icon" width="96">

XenClient is an unofficial fork of Prism Launcher for Minecraft. It uses Prism's native C++ and Qt interface for managing separate game instances, installing mods and modpacks, managing accounts, and selecting Java runtimes. XenClient uses a black and purple theme by default.

## Arch Linux

From the root of the XenClient checkout, initialize the submodules and build the native package.

```sh
git submodule update --init --recursive
makepkg -si
```

Launch `xenclient` from your desktop menu or a terminal. On a regular Linux installation, XenClient stores its data in `${XDG_DATA_HOME:-$HOME/.local/share}/XenClient`. Use `XENCLIENT_DATA_DIR` or `--dir` to select another directory. Portable builds store data in `XenClientData` next to the portable marker.

## Building from source

Use CMake, Ninja, a C++23 compiler, a JDK that supports Java 7 compilation targets such as JDK 17, and the dependencies listed in the [Arch package recipe](PKGBUILD). Set `JAVA_HOME` to the JDK 17 installation if a newer JDK is your system default.

```sh
git submodule update --init --recursive
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DLauncher_ENABLE_JAVA_DOWNLOADER=ON
cmake --build build
QT_QPA_PLATFORM=offscreen ctest --test-dir build --output-on-failure
```

The executable is `build/xenclient`. Use an install tree to run the launcher with its Java helper JARs and desktop integration.

## Offline accounts

Open **Accounts → Manage Accounts → Add Offline** and enter a player name. The first account becomes the default. Offline profiles work for single-player and servers configured to accept offline accounts. If an instance needs game files, use **Edit Instance → Version → Download All**.

## Optional service credentials

Microsoft sign-in and CurseForge downloads require credentials issued for your XenClient build. Enter the Microsoft client ID and CurseForge key in **Settings → Services**, and restart XenClient, or provide them at configure time with `Launcher_MSA_CLIENT_ID` and `Launcher_CURSEFORGE_API_KEY`. Configure the Microsoft application for the loopback redirect used by portable builds and for `xenclient://oauth/microsoft` if you register the desktop URL handler. Screenshot uploads to Imgur use `Launcher_IMGUR_CLIENT_ID`. Modrinth works with the default configuration.

## Upstream and licensing

XenClient is developed independently of the Prism Launcher project. The launcher code is licensed under GPL-3.0-only. See [LICENSE](LICENSE) and [COPYING.md](COPYING.md) for the license and attribution notices. Retained Prism Launcher artwork is covered by the [CC BY-SA 4.0 artwork license](program_info/LICENSE).

Copyright © 2022–2026 Prism Launcher Contributors, © 2021–2022 PolyMC Contributors, and © 2012–2021 MultiMC Contributors.

[Prism Launcher source](https://github.com/PrismLauncher/PrismLauncher) · [Upstream documentation](https://prismlauncher.org/wiki/) · [Upstream translations](https://github.com/PrismLauncher/Translations)

## Upstream sponsors and partners

The upstream Prism Launcher project thanks its backers over at Open Collective. Support Prism Launcher by [becoming a backer](https://opencollective.com/prismlauncher).

[![OpenCollective Backers](https://opencollective.com/prismlauncher/backers.svg?width=890&limit=1000)](https://opencollective.com/prismlauncher#backers)

Thanks to JetBrains for providing Prism Launcher a few licenses for all their products, as part of their [Open Source program](https://www.jetbrains.com/opensource/).

<a href="https://jb.gg/OpenSource">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://www.jetbrains.com/company/brand/img/logo_jb_dos_4.svg">
  <source media="(prefers-color-scheme: light)" srcset="https://resources.jetbrains.com/storage/products/company/brand/logos/jetbrains.svg">
  <img alt="JetBrains logo" src="https://resources.jetbrains.com/storage/products/company/brand/logos/jetbrains.svg" width="40%">
</picture>
</a>

Thanks to Weblate for hosting Prism Launcher translations.

<a href="https://hosted.weblate.org/engage/prismlauncher/">
<img src="https://hosted.weblate.org/widgets/prismlauncher/-/open-graph.png" alt="Translation status" width="300" />
</a>

Thanks to Netlify for providing Prism Launcher their excellent web services, as part of their [Open Source program](https://www.netlify.com/open-source/).

<a href="https://www.netlify.com"> <img src="https://www.netlify.com/v3/img/components/netlify-color-accent.svg" alt="Deploys by Netlify" /> </a>

Thanks to the awesome people over at [MacStadium](https://www.macstadium.com/), for providing M1-Macs for development purposes!

<a href="https://www.macstadium.com"><img src="https://uploads-ssl.webflow.com/5ac3c046c82724970fc60918/5c019d917bba312af7553b49_MacStadium-developerlogo.png" alt="Powered by MacStadium" width="300"></a>
