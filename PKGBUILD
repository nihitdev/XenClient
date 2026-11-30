# Maintainer: XenClient contributors
pkgname=xenclient
pkgver=12.0.0
pkgrel=2
pkgdesc='Minecraft instance manager and unofficial fork of Prism Launcher'
arch=('x86_64')
license=('GPL-3.0-only' 'CC-BY-SA-4.0')
depends=('cmark' 'glibc' 'hicolor-icon-theme' 'libarchive' 'libgcc' 'libgl'
         'libstdc++' 'pciutils' 'qt6-base' 'qt6-imageformats' 'qt6-networkauth'
         'qt6-svg' 'qrencode' 'tomlplusplus' 'xdg-utils' 'zlib')
makedepends=('cmake' 'extra-cmake-modules' 'git' 'jdk17-openjdk'
             'ninja' 'pkgconf' 'python' 'scdoc')
optdepends=('java-runtime: run Minecraft using a system Java installation'
            'glfw: use a system GLFW library'
            'openal: use a system OpenAL library'
            'qt6-wayland: native Wayland support'
            'xorg-xrandr: display detection in legacy LWJGL games')
options=('!debug' '!lto')

# Build from the root of a XenClient checkout with initialized submodules.
build() {
    local java_home=/usr/lib/jvm/java-17-openjdk
    JAVA_HOME="$java_home" PATH="$java_home/bin:$PATH" cmake -S "$startdir" -B "$srcdir/build" -G Ninja \
        -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_INSTALL_PREFIX=/usr \
        -DLauncher_BUILD_PLATFORM=archlinux \
        -DLauncher_ENABLE_JAVA_DOWNLOADER=ON
    cmake --build "$srcdir/build"
}

check() {
    QT_QPA_PLATFORM=offscreen ctest --test-dir "$srcdir/build" --output-on-failure
}

package() {
    DESTDIR="$pkgdir" cmake --install "$srcdir/build"
}
