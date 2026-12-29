{
  config,
  pkgs,
  lib,
  ...
}:

let
  # ------ Parsers :: CSS

  parser = {
    css =
      rules:
      let
        renderDeclaration = property: value: "${property}:${value};";

        renderRule =
          selector: declarations:
          "${selector}{"
          + builtins.concatStringsSep "" (
            builtins.map (property: renderDeclaration property declarations.${property}) (
              builtins.attrNames declarations
            )
          )
          + "}";

      in
      builtins.concatStringsSep "" (
        builtins.map (selector: renderRule selector rules.${selector}) (builtins.attrNames rules)
      );
    # svg = { };
    # toml = { };
  };

  # ------ Vars :: Themes

  username = "iqra";
  iqraName = "iqra";
  iqraPort = 80;

  bashColors = {
    RESET = "0";
    BOLD = "1";
    BLACK = "30";
    RED = "31";
    GREEN = "32";
    YELLOW = "33";
    BLUE = "34";
    MAGENTA = "35";
    CYAN = "36";
    WHITE = "37";
    GRAY = "90";
    LIGHTRED = "91";
    LIGHTGREEN = "92";
    LIGHTYELLOW = "93";
    LIGHTBLUE = "94";
    LIGHTMAGENTA = "95";
    LIGHTCYAN = "96";
  };

  bashColorInit = builtins.concatStringsSep "\n" (
    builtins.map (name: "${name}=\"\\e[${bashColors.${name}}m\"") (builtins.attrNames bashColors)
  );

  themes = {
    catppuccinMocha = {
      bg = "#1e1e2e";
      bgDark = "#11111b";
      bgAlt = "#313244";
      fg = "#cdd6f4";
      muted = "#a6adc8";
      accent10 = "#cba6f7";
      accent20 = "#b4befe";
      danger = "#f38ba8";
      warning = "#fab387";
      success = "#a6e3a1";
    };
  };

  theme = {
    current = themes.catppuccinMocha // {
      accent20 = "#f5c2e7"; # pink
      # accent20 = "#89b4fa"; # blue
      # accent20 = "#f38ba8"; # red
      # accent20 = "#a6e3a1"; # green
      # accent20 = "#fab387"; # peach
      # accent20 = "#89dceb"; # sky
      # accent20 = "#b4befe"; # lavender
    };

    font = {
      family = "JetBrainsMono Nerd Font";
      size = "11";
    };

    spacing = {
      sm = "4";
      md = "8";
      lg = "16";
    };
  };

  # ------ Vars :: Packages

  packages = {
    desktop = with pkgs; [
      waybar
      mako
      swaybg
      libnotify
      nemo-with-extensions
      mc
      mousepad
      rama.appGo.tilekeeper
      rama.appRust.favnyr
      rama.appCpp.luciole
    ];

    themes = with pkgs; [
      dracula-theme
      adwaita-icon-theme
    ];

    system = with pkgs; [
      alacritty
      foot
      pciutils
      # rama.appC.tmux
    ];

    gparted = with pkgs; [
      gparted
      polkit_gnome
      gnome-disk-utility
    ];

    office = with pkgs; [
      xournalpp
    ];

    commandUtils = with pkgs; [
      brightnessctl
      udiskie
      wl-clipboard
      grim
      slurp
      wf-recorder

      tree
      jq
      wget
      curl
      unzip
      zip
      p7zip
    ];

    browsers = with pkgs; [
      brave-origin
      firefox
      librewolf
    ];

    networking = with pkgs; [
      bluez
      wiremix
      transmission_4-gtk

      rama.appGo.resterm
      rama.appRust.impala
      rama.appRust.bluetui
    ];

    development = with pkgs; [
      git
      nodejs_26
      github-desktop
      nixfmt
      python3

      lapce
      # micro
      # fresh-editor
      zed-editor
      vscodium
    ];

    developmentFikret = with pkgs; [
      gcc
      gnumake
      pkg-config
      SDL2
    ];

    developmentRuby = with pkgs; [
      ruby
      rubyPackages.standard
    ];

    developmentLua = with pkgs; [
      lua
    ];

    developmentNim = with pkgs; [
      nim
    ];

    developmentJava = with pkgs; [
      jdk
    ];

    developmentSql = with pkgs; [
      postgresql
    ];

    developmentRust = with pkgs; [
      rustc
      cargo
      rustfmt
      clippy
      gcc
      file
    ];

    developmentGo = with pkgs; [
      go
    ];

    developmentZig = with pkgs; [
      zig
    ];

    developmentAndroid = with pkgs; [
      android-studio
      androidSdk
      android-tools
      universal-android-debloater
    ];

    developmentAndroidSamsung = with pkgs; [
      heimdall
      usbutils
    ];

    containers = with pkgs; [
      docker
      rama.appRust.oxker
      _86box-with-roms
      dosbox-x
      qemu_kvm
    ];

    creative = with pkgs; [
      blender
      gimp
      inkscape
      librecad
      kdePackages.kdenlive

      imagemagick
      darktable
      imv

      # oxipng
      # pngquant
      # jpegoptim
      # svgo

      # webp-pixbuf-loader
      # gdk-pixbuf
      # xarchiver
      # pcmanfm
      # lxmenu-data

    ];

    media = with pkgs; [
      video-downloader
      ffmpeg
      vlc
    ];

    games = with pkgs; [
      ut1999
      supertuxkart
      openttd
      zsnes
    ];

    misc = with pkgs; [
      xkeyboard-config
      libxkbcommon
      rama.appRust.weathr
    ];

    customApps = builtins.attrValues rama.app;
    scripts = builtins.attrValues rama.script;
  };

  # ------ Vars :: Sway

  workspaces = builtins.genList (n: toString (n + 1)) 9;

  workspaceBindings = builtins.concatStringsSep "\n" (
    map (n: ''
      bindsym $mod+${n} workspace number ${n}
      bindsym $mod+Shift+${n} move container to workspace number ${n}
    '') workspaces
  );

  # ------ Home Config

  tilekeeperConfig = pkgs.writeText "tilekeeper-config.toml" ''
    [tilekeeper]
    defaultLayout = "MasterStack"
    stackSide = "righ"
    masterWidth = 50
    visibleStackLimit = 0

    [workspace.1]
    defaultLayout = "MasterStack"

    [workspace.2]
    defaultLayout = "MasterStack"

    [workspace.3]
    defaultLayout = "MasterStack"

    [workspace.4]
    defaultLayout = "MasterStack"

    [workspace.5]
    defaultLayout = "MasterStack"

    [workspace.6]
    defaultLayout = "MasterStack"

    [workspace.7]
    defaultLayout = "MasterStack"

    [workspace.8]
    defaultLayout = "MasterStack"

    [workspace.9]
    defaultLayout = "MasterStack"
  '';

  # ------ Custom Scripts

  rama = {
    script = {
      waybarBluetooth = pkgs.writeShellScriptBin "rama-waybar-bluetooth" ''
        if bluetoothctl show 2>/dev/null | grep -q "Powered: yes"; then
          printf '{"text":"bt:1","class":"bt-on"}'
        else
          printf '{"text":"bt:0","class":"bt-off"}'
        fi
      '';

      waybarCamera = pkgs.writeShellScriptBin "rama-waybar-camera" ''
        if ls /dev/video* >/dev/null 2>&1; then
          printf '{"text":"cam:1","class":"active"}'
        else
          printf '{"text":"cam:0","class":"inactive"}'
        fi
      '';

      waybarMicrophone = pkgs.writeShellScriptBin "rama-waybar-microphone" ''
        mic=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ 2>/dev/null)

        if echo "$mic" | grep -q MUTED; then
          printf '{"text":"mic:0","class":"inactive"}'
        else
          printf '{"text":"mic:1","class":"active"}'
        fi
      '';

      toggleSignals = pkgs.writeShellScriptBin "rama-toggle-signals" ''
        wifi=$(iwctl device wlan0 show 2>/dev/null | awk '/Powered/ {print $NF}')
          if [ "$wifi" = "on" ]; then
            iwctl device wlan0 set-property Powered off
            bluetoothctl power off
            notify-send "Radio" "Wi-Fi and Bluetooth disabled"
          else
            iwctl device wlan0 set-property Powered on
            notify-send "Radio" "Wi-Fi enabled"
          fi
      '';

      batteryMonitor = pkgs.writeShellScriptBin "rama-battery-monitor" ''
        BATTERY="/sys/class/power_supply/BAT0"
        THRESHOLD=10
        STATE_FILE="''${XDG_RUNTIME_DIR}/battery-notified"

        while true; do
          if [ -r "$BATTERY/capacity" ] && [ -r "$BATTERY/status" ]; then
            capacity=$(cat "$BATTERY/capacity")
            status=$(cat "$BATTERY/status")

            if [ "$capacity" -le "$THRESHOLD" ] && [ "$status" = "Discharging" ]; then
              if [ ! -f "$STATE_FILE" ]; then
                notify-send \
                  -u critical \
                  -i battery-caution \
                  "Low Battery" \
                  "Battery is at ''${capacity}%"

                touch "$STATE_FILE"
              fi
            else
              # Reset the notification once the battery is charged
              # or goes above the threshold.
              rm -f "$STATE_FILE"
            fi
          fi

          sleep 30
        done
      '';

      coquiLaunch = pkgs.writeShellScriptBin "rama-coqui-launch" ''
        # Check whether Coqui is already running.
        if swaymsg -t get_tree |
          jq -e '.. | objects | select(.app_id? == "floating-terminal")' >/dev/null 2>&1; then

          # Bring the existing window forward.
          swaymsg '[app_id="floating-terminal"]' focus

          # Restore its dimensions and position.
          swaymsg '[app_id="floating-terminal"]' resize set width 350 px height 400 px
          swaymsg '[app_id="floating-terminal"]' move position center

          exit 0
        fi

        # Launch Coqui in a floating Foot terminal.
        exec ${pkgs.foot}/bin/foot \
          --app-id=floating-terminal \
          -e ${pkgs.lua}/bin/lua "$HOME/scripts/coqui.lua"
      '';

    };

    app = {
      jaiba = pkgs.rustPlatform.buildRustPackage rec {
        pname = "jaiba";
        version = "2026.8";

        src = pkgs.fetchFromGitHub {
          owner = "rama-oi";
          repo = "jaiba";
          rev = "179c189e7f10e382f82088d6a290d3b0b3a923ba";
          hash = "sha256-hA2Lv1D4kA8wxvGzhhe2uUkfF1i++YD/lSGdIisG/Nw=";
        };

        cargoHash = "sha256-r5vNY65lxhSoWNGxHjEcAOxhHgnpQGj6WWXqNI/AgUU=";
        doCheck = false;
      };

      caiman = pkgs.rustPlatform.buildRustPackage rec {
        pname = "caiman";
        version = "2026.1";

        src = pkgs.fetchFromGitHub {
          owner = "rama-oi";
          repo = "caiman";
          rev = "b64a52c2487187890c93da6707713252abfa32b8";
          hash = "sha256-lpPClOtDLy2mf9ug2P+8FDONEv63piO61QFBJPWsJmA=";
        };

        nativeBuildInputs = with pkgs; [
          pkg-config
        ];

        buildInputs = with pkgs; [
          libxkbcommon
        ];

        cargoHash = "sha256-mnjFMmwAyKkFA7uLl4Xdk8geI7ZlXP+niVqCEu2YOGI=";
        doCheck = false;
      };

      carey = fetchTarball {
        url = "https://github.com/rama-oi/carey/archive/refs/tags/2026.2.tar.gz";
        sha256 = "1k6sip49faaj7vl8jx765410b6afwdkbjdyzbcvq7z09ib20mir9";
      };

      iqra = pkgs.rustPlatform.buildRustPackage rec {
        pname = "iqra";
        version = "0.1.0";

        src = pkgs.fetchFromGitHub {
          owner = "rama-oi";
          repo = "iqra";
          rev = "c6c4ade11b2434c03306edfa7e93618143b8d085";
          hash = "sha256-kdqbO31MpzJ5Bxtzzeeoj6NxDbzCj7iw5JsmdN2vkts=";
        };

        sourceRoot = "${src.name}/backend";

        cargoLock.lockFile = "${src}/backend/Cargo.lock";

        nativeBuildInputs = with pkgs; [
          pkg-config
        ];

        buildInputs = with pkgs; [
          zlib
        ];

        doCheck = false;
      };
    };

    appRust = {
      favnyr = pkgs.rustPlatform.buildRustPackage rec {
        pname = "Favnyr";
        version = "v0.3.9";

        src = pkgs.fetchFromGitHub {
          owner = "GlitchAwakened";
          repo = "Favnyr";
          rev = "f437e99859da90bd902f53cd80b094d76d32cb9c";
          hash = "sha256-Mirrj7wk9qigD+iOhHJ15aJzjgwQrfXWc5hmEaBTl5A=";
        };

        cargoHash = "sha256-knRxvHSXtOEHuYW8pC1Gms2jXMGRV5EDIfvumpIJd4M=";

        nativeBuildInputs = with pkgs; [
          pkg-config
          autoPatchelfHook
          makeWrapper
        ];

        buildInputs = with pkgs; [
          fontconfig
          wayland
          libxkbcommon
          libX11
          libXcursor
          libXrandr
          libXi
          libGL
          vulkan-loader
          stdenv.cc.cc.lib
        ];

        postInstall = ''
          wrapProgram $out/bin/favnyr \
            --prefix PATH : ${
              pkgs.lib.makeBinPath [
                pkgs.p7zip
                pkgs.poppler-utils
              ]
            } \
            --prefix LD_LIBRARY_PATH : ${
              pkgs.lib.makeLibraryPath [
                pkgs.wayland
                pkgs.libxkbcommon
                pkgs.libGL
                pkgs.vulkan-loader
                pkgs.libX11
                pkgs.libXcursor
                pkgs.libXrandr
                pkgs.libXi
                pkgs.fontconfig
                pkgs.stdenv.cc.cc.lib
              ]
            }'';

        doCheck = false;
      };

      impala = pkgs.rustPlatform.buildRustPackage rec {
        pname = "impala";
        version = "v0.8.0";

        src = pkgs.fetchFromGitHub {
          owner = "pythops";
          repo = "impala";
          rev = "f5f74d5fc25090a4e25e96de1a7ddaae6ce0f9ca";
          hash = "sha256-cxgPFLg//fwsPehyIhhP8AQLRnM3KQ8Th7+BpGlJfi8=";
        };

        cargoHash = "sha256-URReJVoE4CN+utSX58nbfhJxClWLbCvWFLgYF00JXWg=";
        doCheck = false;
      };

      bluetui = pkgs.rustPlatform.buildRustPackage rec {
        pname = "bluetui";
        version = "v0.8.1";

        src = pkgs.fetchFromGitHub {
          owner = "pythops";
          repo = "bluetui";
          rev = "c959c09bb17bb8036b56980903fe9e1aaad655df";
          hash = "sha256-K+QAU9/XdGZonsKjBXbPbpJhWIHyaqxP6eb670n81LU=";
        };

        cargoHash = "sha256-i77j7hKtVxDDiHEBz5E7iwGXWYg0f/NfwFnN71QfgPU=";
        doCheck = false;
      };

      oxker = pkgs.rustPlatform.buildRustPackage rec {
        pname = "oxker";
        version = "v0.13.4";

        src = pkgs.fetchFromGitHub {
          owner = "mrjackwills";
          repo = "oxker";
          rev = "${version}";
          hash = "sha256-5tbH4bLP6xFG+mf7YRjQryV7kwi9CwCzTp0KXkD858E=";
        };

        cargoHash = "sha256-pJAnR0P5/vA9HbljbC3XhQbpiSeq3oBDCCaMuwfzLZ4=";
        doCheck = false;
      };

      weathr = pkgs.rustPlatform.buildRustPackage rec {
        pname = "weathr";
        version = "v1.4.0";

        src = pkgs.fetchFromGitHub {
          owner = "Veirt";
          repo = "weathr";
          rev = "${version}";
          hash = "sha256-BaG8K17RNuswtGx74CEBzMKjFMaNW0RZ5FjM3EfSVTE=";
        };

        cargoHash = "sha256-xIjFleANgzoTS+4Yky+mvtX1IeU6IdaH1YuB8W8bYIo=";
        doCheck = false;
      };
    };

    appGo = {
      resterm = pkgs.buildGoModule rec {
        pname = "resterm";
        version = "v1.2.4";

        src = pkgs.fetchFromGitHub {
          owner = "unkn0wn-root";
          repo = "resterm";
          rev = "${version}";
          hash = "sha256-vp1/yWDqx8fQp4NifjENr/x8e0TVSRlLYv7TshfwC2Y=";
        };

        vendorHash = "sha256-AYe9qB4t1ocL3qQpwXz1Rm91q238rD68ewcwjUxO9nM=";
        doCheck = false;
      };

      tilekeeper = pkgs.buildGoModule rec {
        pname = "tilekeeper";
        version = "v0.1.2";

        src = pkgs.fetchFromGitHub {
          owner = "mschulkind-oss";
          repo = "tilekeeper";
          rev = "${version}";
          hash = "sha256-3EU2b/xHaEaIwZgFALjTmr8GcYzZ2QV6ulELnklOYL8=";
        };

        subPackages = [ "cmd/tilekeeper" ];

        vendorHash = "sha256-pbA/AlBz3cQYRTMnQ/qBPcinYOKokrBLNhkbRTq54gE=";
        doCheck = false;
      };
    };

    appCpp = {
      luciole =
        let
          waylandProtocols' = pkgs.wayland-protocols.overrideAttrs (_: {
            version = "1.49";
            src = pkgs.fetchurl {
              url = "https://gitlab.freedesktop.org/wayland/wayland-protocols/-/releases/1.49/downloads/wayland-protocols-1.49.tar.xz";
              hash = "sha256-7EyPdJQtbf96zotM5HZPDvn/YYqTXZdOp37e4q0kCxQ=";
            };
          });

          stb' = pkgs.stb.overrideAttrs (_: {
            version = "unstable-2025-10-26";
            src = pkgs.fetchFromGitHub {
              owner = "nothings";
              repo = "stb";
              rev = "f1c79c02822848a9bed4315b12c8c8f3761e1296";
              hash = "sha256-BlyXJtAI7WqXCTT3ylww8zoG0hBxaojJnQDvdQOXJPE=";
            };
          });

          pixbufWithGlycin = pkgs.gdk-pixbuf.overrideAttrs (previous: {
            version = "2.44.6";

            src = pkgs.fetchurl {
              url = "https://download.gnome.org/sources/gdk-pixbuf/2.44/gdk-pixbuf-2.44.6.tar.xz";
              hash = "sha256-FAwtC4mfz4U+6SsmNzydwijbzeCCCkJGaT9DKKJ0Zvo=";
            };

            buildInputs = (previous.buildInputs or [ ]) ++ [
              pkgs.libglycin
              pkgs.glycin-loaders
              pkgs.shared-mime-info
            ];

            preBuild = (previous.preBuild or "") + ''
              export XDG_DATA_DIRS="${pkgs.glycin-loaders}/share:${pkgs.shared-mime-info}/share:''${XDG_DATA_DIRS:-}"
            '';

            mesonFlags =
              builtins.filter (
                flag:
                !(pkgs.lib.any (name: pkgs.lib.hasPrefix "-D${name}=" flag) [
                  "glycin"
                  "builtin_loaders"
                  "png"
                  "jpeg"
                  "gif"
                  "tiff"
                  "others"
                  "legacy_xpm"
                ])
              ) previous.mesonFlags
              ++ [
                "-Dglycin=enabled"
                "-Dbuiltin_loaders=glycin"
                "-Dpng=disabled"
                "-Djpeg=disabled"
                "-Dgif=disabled"
                "-Dtiff=disabled"
                "-Dothers=disabled"
                "-Dlegacy_xpm=disabled"
              ];
          });

          svgWithGlycin = pkgs.librsvg.override {
            gdk-pixbuf = pixbufWithGlycin;
          };

        in
        pkgs.stdenv.mkDerivation (finalAttrs: {
          pname = "luciole";
          version = "1.0.0";

          src = pkgs.fetchFromGitHub {
            owner = "noctalia-dev";
            repo = "luciole";
            rev = "v${finalAttrs.version}";
            hash = "sha256-RG+wFLJzWI58MYYsb4v0D716NYIXMO8vHc/CYX0OqV0=";
          };

          nativeBuildInputs = with pkgs; [
            meson
            ninja
            pkg-config
            python3
            wayland-scanner
            autoAddDriverRunpath
            makeWrapper
          ];

          nativeCheckInputs = with pkgs; [
            dbus
            glib
          ];

          buildInputs = with pkgs; [
            wayland
            waylandProtocols'
            libglvnd
            libxkbcommon
            freetype
            fontconfig
            cairo
            glib
            curl
            libxml2
            pango
            harfbuzz
            libpng
            libarchive
            xz
            acl
            libwebp
            pixbufWithGlycin
            svgWithGlycin
            glycin-loaders
            stb'
            nlohmann_json
            tomlplusplus
          ];

          preConfigure = pkgs.lib.optionalString pkgs.stdenv.cc.isGNU ''
            export AR="${pkgs.stdenv.cc.cc}/bin/gcc-ar"
            export RANLIB="${pkgs.stdenv.cc.cc}/bin/gcc-ranlib"
          '';

          mesonBuildType = "release";

          mesonFlags = [
            "-Dtests=disabled"
          ];

          postFixup = ''
            wrapProgram "$out/bin/luciole" \
              --suffix PATH : "${
                lib.makeBinPath (
                  with pkgs;
                  [
                    xdg-terminal-exec
                    ffmpeg
                    ffmpegthumbnailer
                    bat
                    bubblewrap
                    poppler-utils
                    _7zz
                  ]
                )
              }" \
              --suffix GIO_EXTRA_MODULES : "${
                lib.makeSearchPath "lib/gio/modules" (
                  with pkgs;
                  [
                    gvfs
                    glib-networking
                    dconf.lib
                  ]
                )
              }" \
              --suffix XDG_DATA_DIRS : "${pkgs.glib.getSchemaDataDirPath pkgs.gsettings-desktop-schemas}:${
                lib.makeSearchPath "share" (
                  with pkgs;
                  [
                    adwaita-icon-theme
                    shared-mime-info
                    glycin-loaders
                  ]
                )
              }"
          '';

          passthru.glycinLoaders = pkgs.glycin-loaders;

          meta = {
            description = "Luciole, a native Wayland file manager using Noctalia rendering and controls";
            homepage = "https://github.com/noctalia-dev/luciole";
            license = lib.licenses.mit;
            platforms = lib.platforms.linux;
            mainProgram = "luciole";
          };
        });
    };
  };

  # ------ Android SDK

  androidComposition = pkgs.androidenv.composeAndroidPackages {
    platformVersions = [
      "10"
      "11"
      "12"
      "13"
      "14"
      "15"
      "16"
      "21"
      "36"
      "37"
    ];

    abiVersions = [
      "x86_64"
      "x86"
    ];

    includeEmulator = true;
    includeSystemImages = true;

    systemImageTypes = [ "default" ];

    includeNDK = true;
    includeSources = false;
  };

  androidSdk = androidComposition.androidsdk;

  # ------ GRUB :: Catppuccin Mocha Theme
  grubTheme = pkgs.runCommand "rama-grub-theme" { } ''
    mkdir -p $out

    cat > $out/theme.txt <<'EOF'
    # rama GRUB Theme
    # Catppuccin Mocha

    title-text: ""

    desktop-color: "${theme.current.bgDark}"

    terminal-font: "Unifont Regular 16"
    terminal-left: "0"
    terminal-top: "0"
    terminal-width: "100%"
    terminal-height: "100%"
    terminal-border: "0"

    # NixOS title
    + label {
      left = 50%-300
      top = 12%
      width = 600
      height = 40

      text = "NIXOS"
      align = "center"

      font = "Unifont Regular 24"
      color = "${theme.current.accent10}"
    }

    # Subtitle
    + label {
      left = 50%-300
      top = 18%
      width = 600
      height = 30

      text = "system generations"
      align = "center"

      font = "Unifont Regular 16"
      color = "${theme.current.muted}"
    }

    # Generation menu
    + boot_menu {
      left = 50%-300
      top = 30%
      width = 600
      height = 45%

      item_font = "Unifont Regular 16"
      selected_item_font = "Unifont Regular 16"

      item_color = "${theme.current.muted}"
      selected_item_color = "${theme.current.accent20}"

      item_height = 42
      item_padding = 8
      item_spacing = 6

      icon_width = 32
      icon_height = 32
      item_icon_space = 16

      scrollbar = false
    }

    # Countdown
    + label {
      left = 50%-300
      top = 82%
      width = 600
      height = 30

      align = "center"

      id = "__timeout__"
      text = "Booting in %d seconds"

      font = "Unifont Regular 16"
      color = "${theme.current.muted}"
    }

    # Countdown progress bar
    + progress_bar {
      left = 50%-300
      top = 88%
      width = 600
      height = 4

      id = "__timeout__"

      fg_color = "${theme.current.accent20}"
      bg_color = "${theme.current.bgAlt}"
      border_color = "${theme.current.bg}"
    }
    EOF
  '';

in
{

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
    ];
  };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 5500 ];
  };

  # ------ Home Config
  system.activationScripts.tilekeeperConfig = ''
    install -d -m 0755 /home/${username}/.config/tilekeeper
    install -m 0644 ${tilekeeperConfig} \
      /home/${username}/.config/tilekeeper/config.toml
    chown ${username}:users \
      /home/${username}/.config/tilekeeper/config.toml
  '';
  # ------ Imports

  imports = [
    ./hardware-configuration.nix
  ];

  # ------ System

  time.timeZone = "America/Los_Angeles";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };
  };

  # ------ Nix :: experimental features

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # ------ Nix :: nixpkgs settings

  nixpkgs.config = {
    android_sdk.accept_license = true;
    allowUnfree = true;
  };

  # ------ Boot :: GRUB
  boot = {
    kernel.sysctl."net.ipv4.ip_unprivileged_port_start" = 80;

    loader = {
      systemd-boot.enable = false;

      efi.canTouchEfiVariables = true;

      grub = {
        enable = true;

        efiSupport = true;
        device = "nodev";

        gfxmodeEfi = "1920x1080";
        gfxpayloadEfi = "keep";

        timeoutStyle = "menu";

        configurationLimit = 10;
        theme = grubTheme;
      };
    };

    #initrd.luks.devices."luks-26f0579d-79fe-4ff9-96fa-f432718e7385".device =
     # "/dev/disk/by-uuid/26f0579d-79fe-4ff9-96fa-f432718e7385";
  };

  # ------ Hardware :: Audio

  security.rtkit.enable = true;

  # ------ Networking

  networking = {
    hostName = username;
    hosts."127.0.0.1" = [ iqraName ];
    networkmanager.enable = false;
    wireless.iwd.enable = true;
  };

  hardware.bluetooth.enable = true;

  # ------ Users

  users.users.${username} = {
    isNormalUser = true;
    description = username;

    extraGroups = [
      "wheel"
      "networkmanager"
      "kvm"
      "docker"
      "libvirtd"
    ];
  };

  # ------ Security
  security.sudo.extraConfig = ''
    Defaults timestamp_timeout=-1
  '';

  # ------ Services

  services = {
    xserver = {
      enable = false;

      xkb.extraLayouts.carey = {
        description = "carey";
        languages = [
          "spa"
          "fra"
          "por"
          "ita"
          "ron"
          "cat"
          "glg"
          "oci"
          "srd"
          "lld"
          "roh"
          "ast"
          "arg"
          "cos"
          "wln"
          "mwl"
          "rup"
        ];
        symbolsFile = "${rama.app.carey}/xkb/symbols/carey";
      };
    };

    # ------ Samsung Development
    udev.extraRules = ''
      SUBSYSTEM=="usb", ATTR{idVendor}=="04e8", ATTR{idProduct}=="685d", TAG+="uaccess"
    '';

    postgresql = {
      enable = true;

      ensureDatabases = [
        username
      ];

      ensureUsers = [
        {
          name = username;
          ensureDBOwnership = true;
        }
      ];
    };

    pulseaudio.enable = false;

    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    udisks2.enable = true;
    gvfs.enable = true;

    getty.autologinUser = username;
  };

  # ------ XDG portals

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];
  };

  # xdg.terminal-exec = {
  #   enable = true;
  #   settings = {
  #     default = [
  #       "Alacritty.desktop"
  #     ];
  #   };
  # };

  # ------ Storage

  environment.pathsToLink = [
    "share/thumbnailers"
  ];

  environment.loginShellInit = ''
    if [ "$(tty)" = "/dev/tty1" ]; then
      exec sway
    fi
  '';

  # ------ Environment variables

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    XDG_CURRENT_DESKTOP = "sway";

    ANDROID_HOME = "${androidSdk}/libexec/android-sdk";
  };

  # ------ Virtualization

  virtualisation.docker.enable = true;

  virtualisation.libvirtd = {
    enable = true;

    qemu = {
      package = pkgs.qemu_kvm;
      swtpm.enable = true;
    };
  };

  programs.virt-manager.enable = true;

  # ------ Program :: Sway

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    extraPackages = with pkgs; [ ];
  };

  environment.etc."sway/config".text = ''
    set $mod Mod4

    include /etc/sway/config.d/*

    # Startup
    exec dbus-update-activation-environment --systemd WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP=sway
    exec systemctl --user import-environment WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP

    focus_follows_mouse no

    # Polkit Authentication Agent
    exec ${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1

    # tilekeeper
    exec tilekeeper daemon

    exec udiskie
    exec waybar --config /etc/waybar/config --style /etc/waybar/style.css
    exec rama-battery-monitor
    exec bluetoothctl power off
    exec swaybg -c '${theme.current.accent20}'

    # GTK theme
    exec gsettings set org.gnome.desktop.interface gtk-theme 'Dracula'

    # Window decorations
    default_border pixel 1
    default_floating_border pixel 1

    # Window colors
    client.focused ${theme.current.accent10} ${theme.current.bgAlt} ${theme.current.fg} ${theme.current.accent10} ${theme.current.bgAlt}
    client.unfocused ${theme.current.bg} ${theme.current.bg} ${theme.current.muted} ${theme.current.bgAlt} ${theme.current.bg}

    # Display
    output eDP-1 scale 2

    # Cursor
    seat seat0 xcursor_theme Adwaita 18

    # Keyboard
    input type:keyboard {
        xkb_layout carey
    }

    # Touchpad
    input type:touchpad {
        tap enabled
    }

    # Gaps
    gaps inner 1
    gaps outer 1

    # Floating Terminals
    for_window [app_id="floating-terminal"] floating enable, resize set width 350 px height 400 px, move position center

    # Power
    bindsym $mod+Escape exec swaynag \
      -t custom \
      -m 'Are you sure you want to shut down the computer?' \
      -Z 'Yes' 'systemctl poweroff' \
      -s 'No'

    ${workspaceBindings}

    bindsym $mod+m nop tilekeeper swap-master
    bindsym $mod+z exec foot
    bindsym $mod+space exec rama-coqui-launch
    bindsym $mod+x kill
    bindsym $mod+r reload
    bindsym $mod+comma resize shrink width 1 ppt
    bindsym $mod+period resize grow width 1 ppt
    bindsym $mod+s exec grim -g "$(slurp)" - | wl-copy

    bindsym $mod+Up exec wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 1%+
    bindsym $mod+Down exec wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 1%-

    bindsym $mod+Left exec brightnessctl set 1%-
    bindsym $mod+Right exec brightnessctl set 1%+

    # Volume
    bindsym --locked XF86AudioMute exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle

    # Microphone
    bindsym --locked XF86AudioMicMute exec wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle

    # Touchpad toggle
    bindsym --locked XF86TouchpadToggle exec rama-toggle-signals
  '';

  environment.etc."swaynag/config".text = ''
    [custom]
    background=${theme.current.bgAlt}
    text=${theme.current.fg}
    button-background=${theme.current.accent10}
    button-text=${theme.current.bg}
    border=${theme.current.bgAlt}
    button-border-size=4
    button-padding=4
    button-gap=0
    button-dismiss-gap=4
  '';

  # ------ Program :: Waybar

  environment.etc."waybar/config".text = builtins.toJSON {
    layer = "top";
    position = "top";
    height = 26;
    spacing = theme.spacing.md;

    "modules-left" = [
      "sway/workspaces"
      "wlr/taskbar"
    ];

    "modules-center" = [ ];

    "modules-right" = [
      "network"
      "custom/bluetooth"
      "custom/camera"
      "custom/microphone"
      "sway/language"
      "backlight"
      "pulseaudio"
      "battery"
      "temperature"
      "clock"
      "custom/msg"
    ];

    # "custom/msg" = {
    #   exec = "${rama.script.waybarQuote}/bin/rama-waybar-quote";
    #   format = ":: {} ::";
    #   tooltip = false;
    # };

    "custom/camera" = {
      exec = "${rama.script.waybarCamera}/bin/rama-waybar-camera";
      interval = 2;
      "return-type" = "json";
      format = "{}";
      tooltip = false;
    };

    "custom/microphone" = {
      exec = "${rama.script.waybarMicrophone}/bin/rama-waybar-microphone";
      interval = 2;
      "return-type" = "json";
      format = "{}";
      tooltip = false;
      "on-click" = "foot -e wiremix";
    };

    "sway/workspaces" = {
      "disable-scroll" = true;
      "all-outputs" = true;
      format = "{name}";
    };

    "wlr/taskbar" = {
      format = "{icon}";
      tooltip = false;
      "icon-size" = 16;
      "tooltip-format" = "{title}";
      "on-click" = "activate";
      "on-click-middle" = "close";
      "all-outputs" = true;
      "sort-by" = "name";
    };

    network = {
      interval = 5;
      "format-wifi" = "wf:{essid}:{signalStrength}%";
      "format-ethernet" = "eth:{ifname}";
      "format-disconnected" = "wf:0";
      "on-click" = "foot -e impala";
      tooltip = false;
    };

    "custom/bluetooth" = {
      exec = "${rama.script.waybarBluetooth}/bin/rama-waybar-bluetooth";
      interval = 5;
      "return-type" = "json";
      format = "{}";
      tooltip = false;
      "on-click" = "foot -e bluetui";
    };

    "sway/language" = {
      format = "kbd:{short}";
      tooltip = false;
      "on-click" = "foot -e caiman";
    };

    backlight = {
      interval = 2;
      format = "bri:{percent}%";
      tooltip = false;
    };

    pulseaudio = {
      format = "snd:{volume}%";
      "format-muted" = "snd:{volume}%";
      tooltip = false;
      "on-click" = "foot -e wiremix";
    };

    battery = {
      interval = 10;
      format = "bat:{capacity}%";
      "format-charging" = "bat:{capacity}%";
      "format-full" = "bat:{capacity}%";
      tooltip = false;

      states = {
        warning = 20;
        critical = 10;
      };
    };

    temperature = {
      interval = 5;
      format = "{temperatureF}°F";
      "critical-threshold" = 80;
      tooltip = false;
    };

    clock = {
      interval = 1;
      format = "{:%m/%d | %H:%M}";
      tooltip = false;
    };
  };

  environment.etc."waybar/style.css".text = parser.css {
    "*" = {
      "font-family" = "\"${theme.font.family}\"";
      "font-size" = "${theme.font.size}px";
    };

    "window#waybar" = {
      "background" = theme.current.bg;
      "color" = theme.current.fg;
    };

    "button, button:hover" = {
      "padding" = "0";
      "margin" = "0";
      "background" = "transparent";
      "border" = "0";
      "box-shadow" = "none";
      "text-shadow" = "unset";
      "outline" = "unset";
    };

    "#taskbar" = {
      "background-color" = theme.current.bgAlt;
      "border-radius" = "25px";
      "padding" = "0px ${theme.spacing.md}px";
      "margin" = "0 ${theme.spacing.sm}px";
    };

    "button label, #taskbar button, label" = {
      "color" = theme.current.muted;
      "border" = "none";
      "padding" = "0px ${theme.spacing.md}px";
      "margin" = "${theme.spacing.sm}px";
      "border-radius" = "25px";
      "font-weight" = "bold";
      "min-width" = "${theme.spacing.lg}px";
      "min-height" = "22px";
      "transition" = "0";
    };

    "button:hover label, #taskbar button:hover" = {
      "color" = theme.current.bg;
      "background" = theme.current.accent10;
    };

    "button.focused label" = {
      "color" = theme.current.bg;
      "background" = theme.current.accent20;
    };

    "#taskbar button.active" = {
      "background" = theme.current.accent20;
    };

    "button.urgent label" = {
      "color" = theme.current.bg;
      "background-color" = theme.current.warning;
    };

    "#custom-msg" = {
      color = theme.current.accent10;
      font-weight = "bold";
    };

    "#language" = {
      "min-width" = "70px";
    };

    "#custom-bluetooth.bt-on, #pulseaudio.muted, #battery.critical, #custom-camera.active, #custom-microphone.active" =
      {
        "color" = theme.current.bg;
        "background-color" = theme.current.danger;
      };

    "#battery.warning" = {
      "color" = theme.current.bg;
      "background-color" = theme.current.warning;
    };

    "#battery.charging, #temperature" = {
      "color" = theme.current.bg;
      "background-color" = theme.current.success;
    };

    "#network:hover, #custom-bluetooth:hover, #custom-microphone:hover, #language:hover, #pulseaudio:hover, #battery:hover, #temperature:hover, #clock:hover" =
      {
        "color" = theme.current.bg;
        "background-color" = theme.current.accent20;
      };
  };

  # ------ Program :: Mako

  environment.etc."mako/config".text = ''
    [mode=default]
    background-color=${theme.current.bg}
    text-color=${theme.current.fg}
    border-color=${theme.current.accent10}

    [urgency=critical]
    background-color=${theme.current.danger}
    text-color=${theme.current.bg}
    border-color=${theme.current.danger}
  '';

  # ------ Program :: Alacritty

  environment.etc."alacritty/alacritty.toml".text = ''
    [font]
    normal = { family = "${theme.font.family}" }
    size = ${theme.font.size}
  '';

  # ------ Services :: Battery Charge Limit

  systemd.services.battery-charge-limit = {
    description = "Set battery charging limit to 80%";

    wantedBy = [ "multi-user.target" ];

    after = [ "systemd-udev-settle.service" ];
    wants = [ "systemd-udev-settle.service" ];

    serviceConfig = {
      Type = "oneshot";

      ExecStart = pkgs.writeShellScript "battery-charge-limit" ''
        BATTERY="/sys/class/power_supply/BAT0/charge_control_end_threshold"

        for attempt in $(seq 1 30); do
          if [ -w "$BATTERY" ]; then
            echo 80 > "$BATTERY"
            exit 0
          fi

          sleep 1
        done

        echo "Battery charge threshold unavailable" >&2
        exit 1
      '';
    };
  };

  # ------ Services :: Iqra

  systemd.user.services.iqra = {
    description = "Iqra git client";
    wantedBy = [ "default.target" ];

    path = with pkgs; [
      git
      openssh
    ];

    environment = {
      IQRA_HOST = "127.0.0.1"; # no login yet: keep it on this machine
      IQRA_PORT = toString iqraPort;
      IQRA_ALLOWED_HOSTS = iqraName; # the service only answers to names it is told about
      # IQRA_CLONE_DIR = "/home/${username}/Projects"; # where new clones go (this is the default)
      # SSH_AUTH_SOCK = "%t/ssh-agent"; # with programs.ssh.startAgent = true, for passphrase-protected keys
    };

    serviceConfig = {
      ExecStart = "${rama.app.iqra}/bin/iqra";
      Restart = "on-failure";
      RestartSec = 2;
      NoNewPrivileges = true;
      # PrivateTmp = true;
    };
  };

  # ------ Services :: Polkit

  security.polkit.enable = true;

  # ------ Packages

  environment.systemPackages = builtins.concatLists (builtins.attrValues packages);

  # ------ Fonts

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # ------ App images

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # ------ Bash

  programs.bash = {
    enable = true;

    shellAliases = {
      ls = "ls --color=always --group-directories-first";
      rm = "rm -I --preserve-root";
      cp = "cp -i";
      mv = "mv -i";
      mkdir = "mkdir -p";
      ".." = "cd ..";
      weathr = "weathr --simulate thunderstorm --hide-hud";
      ra = "systemctl --user restart wireplumber";
      serve = "python3 -m http.server 5500 --bind 0.0.0.0";
      system = "lua ~/scripts/system.lua";
    };

    shellInit = ''
      export PATH="$(ruby -e 'puts Gem.user_dir')/bin:$PATH"
    '';

    promptInit = ''
      ${bashColorInit}

      vm() {
          lua "$HOME/scripts/vm.lua" "$@"
      }

      record() {
        clear

        timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
        wf-recorder -o eDP-1 -f "$HOME/Videos/screen-$timestamp.mp4"
      }

      nxu() {
        clear

        current_generation=$(readlink /nix/var/nix/profiles/system | sed -E 's/[^-]*-([0-9]+)-link/\1/')

        printf '%b' "''${YELLOW}Updating NixOS generation ''${LIGHTCYAN}''${current_generation}''${RESET}\n\n"

        if ! sudo nixos-rebuild switch; then
          printf '%b\n' "''${LIGHTRED}Update failed.''${RESET}"
          return 1
        fi

        new_generation=$(readlink /nix/var/nix/profiles/system | sed -E 's/[^-]*-([0-9]+)-link/\1/')

        printf '%b' "\n''${YELLOW}Switched to NixOS generation ''${LIGHTCYAN}''${new_generation}''${RESET}\n"

        # Restart Sway components that don't automatically reload.
        swaymsg reload

        # Restart Waybar.
        pkill waybar 2>/dev/null || true
        nohup waybar --config /etc/waybar/config --style /etc/waybar/style.css >/dev/null 2>&1 &

        printf '%b\n' "''${LIGHTBLUE}Desktop reloaded.''${RESET}"
      }

      nxc() {
        clear
        sudo nix-collect-garbage -d
      }

      nxo() {
        clear
        sudo nix-store --optimise
      }

      DIR="''${BOLD}''${LIGHTGREEN}"
      CMD="''${BOLD}''${LIGHTYELLOW}"

      PS1="\[$DIR\]\w\[$RESET\]\[$CMD\]\$\[$RESET\] "
    '';
  };

  # ------ State version

  system.stateVersion = "26.05";
}
