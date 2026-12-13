# OBS Linux Vulkan/OpenGL game capture

OBS plugin for Vulkan/OpenGL game capture on Linux.

AUR: [obs-vkcapture-git](https://aur.archlinux.org/packages/obs-vkcapture-git/)

**Flatpak:**
* OBS plugin: [com.obsproject.Studio.Plugin.OBSVkCapture](https://github.com/flathub/com.obsproject.Studio.Plugin.OBSVkCapture)
* Capture tools: [org.freedesktop.Platform.VulkanLayer.OBSVkCapture](https://github.com/flathub/org.freedesktop.Platform.VulkanLayer.OBSVkCapture)

## About Flatpak
If you use Flatpak OBS, you need to install Flatpak *OBS plugin*.  
If you use Flatpak Steam, you need to install Flatpak *Capture tools* to be able to capture games running inside Flatpak Steam runtine.

For capturing games outside Flatpak runtime, you need native build regardless of if you are using Flatpak OBS or not.

## Dependencies

* cmake
* pkg-config
* libobs
* libvulkan
* libgl
* libegl
* libX11 (optional)
* libxcb (optional)
* libwayland-client (optional)
* wayland-scanner (optional)

## Fork Additions (Window Title Filtering)

* **Dynamic X11/XWayland window title filtering (`window_title_filter`):** Tracks the live window title (`_NET_WM_NAME` / `WM_NAME`, walking up the X11 parent tree for Wine/Proton/DXVK child windows) and exposes a case-insensitive substring filter in the OBS Game Capture source properties, allowing multiple instances of the same executable (such as multiboxed EVE Online clients) to be captured separately even when titles update after login.
* **Active-window cursor rendering:** When capturing X11/XWayland windows under Wayland, the cursor is rendered only over the currently active window (`_NET_ACTIVE_WINDOW`) instead of being duplicated across every Game Capture source.

## Easy Installation

### Arch Linux / CachyOS (Recommended)

Build and install as a proper `pacman` package (cleanly replaces `obs-vkcapture` and can be reverted anytime with `sudo pacman -S obs-vkcapture`):

    cd packaging/arch
    makepkg -si

### Generic Linux (CMake install / uninstall)

    ./install.sh

To uninstall files installed by `./install.sh`:

    ./install.sh --uninstall

## Building

    mkdir build && cd build
    cmake -DCMAKE_INSTALL_PREFIX=/usr -DCMAKE_BUILD_TYPE=Release ..
    make && make install

## Usage

1. Add `Game Capture` to your OBS scene.
2. Start the game with capture enabled `obs-gamecapture %command%`.
3. (Recommended) Start the game with only Vulkan capture enabled `env OBS_VKCAPTURE=1 %command%` (no `VK_ADD_IMPLICIT_LAYER_PATH` workaround is needed once installed).
4. Optional: Set **Window title filter (substring)** in the OBS Game Capture source properties to target a specific window title.

To change the game name that is displayed in OBS Source properties, set `OBS_VKCAPTURE_NAME=custom_name_here`.

## Troubleshooting

**NVIDIA**

Driver version >= 515.43.04 and `nvidia-drm.modeset=1` kernel parameter are required. In Wayland session make sure OBS is running on Wayland and not XWayland.
