From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Thu, 01 Apr 2021 13:02:41 +0000
Message-ID: <118232.c811891806@nixpkgs.nixlore.dev>
In-Reply-To: <118232@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#issuecomment-811891806
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118232` at 8c60f059 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  83 packages failed to build:

- gnomeExtensions.activities-configurator <https://gist.github.com/bddcd3588ac3ca701893df0895494519>
- gnomeExtensions.alttab-mod <https://gist.github.com/abeec57fa39228af75003e23fb37257e>
- gnomeExtensions.appindicator-support <https://gist.github.com/f4c76679e2b9d9a73a0ef8e21f9013f1>
- gnomeExtensions.applications-menu <https://gist.github.com/63d099fa4fdea471734c4c045d05becb>
- gnomeExtensions.applications-overview-tooltip <https://gist.github.com/de7f05d1b2ed12b2c5027cbc2f06b175>
- gnomeExtensions.archlinux-updates-indicator <https://gist.github.com/c013bd689d4c908f8178597450529698>
- gnomeExtensions.arrange-windows <https://gist.github.com/2562ebd610fd1808edc0b371d7e56b14>
- gnomeExtensions.auto-move-windows <https://gist.github.com/58aeb9b881e46b7723c287a06c60e460>
- gnomeExtensions.babar <https://gist.github.com/02e2e2d7a9f93fbf41c079560a075c06>
- gnomeExtensions.bing-wallpaper-changer <https://gist.github.com/517337c0061731408214cccb6b52eb67>
- gnomeExtensions.bluetooth-quick-connect <https://gist.github.com/3e0a7666bb054679ffb8cc31a3f9d6e2>
- gnomeExtensions.bring-out-submenu-of-power-offlogout-button <https://gist.github.com/1f12cc5bd5af7c0c0c5d8a24271178f1>
- gnomeExtensions.color-picker <https://gist.github.com/48082eb6852466a42176bbf98aa4c991>
- gnomeExtensions.compiz-alike-magic-lamp-effect <https://gist.github.com/d8717663af06a727d0518ac5b1bc381d>
- gnomeExtensions.compiz-alike-windows-effect <https://gist.github.com/a54dc12b3be33f4b349703ce9a858989>
- gnomeExtensions.compiz-windows-effect <https://gist.github.com/7584b08d4a715b2fdcd4a2499b4966c6>
- gnomeExtensions.control-blur-effect-on-lock-screen <https://gist.github.com/0142d3cc5549f153ffb0c370087d8adf>
- gnomeExtensions.custom-vpn-toggler <https://gist.github.com/6e663583add84ec01022cc0b01a2b4e4>
- gnomeExtensions.ddterm <https://gist.github.com/685173d468a1a684ef0675b3aad273c2>
- gnomeExtensions.desktop-lyric <https://gist.github.com/13ee7f765ae53e6c07b63ddb8c4fb461>
- gnomeExtensions.disconnect-wifi <https://gist.github.com/4e789fcb93b5dad5092171b9af2ee5c2>
- gnomeExtensions.eruption-profile-switcher <https://gist.github.com/a6cb5b10299c5652006fab33a60b8161>
- gnomeExtensions.extension-list <https://gist.github.com/bcc3bba2e48e5d0a6ce07a911dcafaa2>
- gnomeExtensions.extensions-in-system-menu <https://gist.github.com/13e6d25185dbab7d6c86426458af7140>
- gnomeExtensions.frippery-applications-menu <https://gist.github.com/a805868860debbdd813b156b41a69c31>
- gnomeExtensions.fullscreen-hot-corner <https://gist.github.com/dac30e337db6c0ede4a88693f331014f>
- gnomeExtensions.fullscreen-notifications <https://gist.github.com/380708412988da0185f4bd204dcf5ff1>
- gnomeExtensions.haguichi-indicator <https://gist.github.com/558d952c4dc751994d4b56f712ddd271>
- gnomeExtensions.hue-lights <https://gist.github.com/9cd1eed597c235ee2eacd4f410403921>
- gnomeExtensions.ibus-tweaker <https://gist.github.com/32c03ef84af438ad7bb3069b7a8a48a5>
- gnomeExtensions.ideapad <https://gist.github.com/159b2ea682d6216d89f49a29929fae71>
- gnomeExtensions.just-perfection <https://gist.github.com/fe5d0b63420c2bfe677b939a634efac2>
- gnomeExtensions.kimpanel <https://gist.github.com/5b199e176cd8630caad39d03d262e020>
- gnomeExtensions.kitchen-timer <https://gist.github.com/033eec6418dac5c73f9beb073a7ffb66>
- gnomeExtensions.latency-monitor <https://gist.github.com/6593ebd1df9b6b3f88d5afda95e881d2>
- gnomeExtensions.launch-new-instance <https://gist.github.com/a469dcd7f45af4e7ae8b849fad13e231>
- gnomeExtensions.light-dict <https://gist.github.com/7cd5acf3653fc3d5c2f4ba9a622b5e1a>
- gnomeExtensions.lock-keys <https://gist.github.com/031c341018a34ea450d2c24dd70955b5>
- gnomeExtensions.lock-keys-2 <https://gist.github.com/dd15b25cee8ae4a6bf1b02ca1d890606>
- gnomeExtensions.messaging-menu <https://gist.github.com/60017d600d36ab3a22b0ec5652fac304>
- gnomeExtensions.move-clock <https://gist.github.com/fb9f39316c957c09e240ffe38c827680>
- gnomeExtensions.native-window-placement <https://gist.github.com/646db59beb5863a7d6dd27dacee8cf34>
- gnomeExtensions.net-speed-simplified <https://gist.github.com/8223fee6a9694f55ae0acb99323e0850>
- gnomeExtensions.new-mail-indicator <https://gist.github.com/f5e73366278d7f1fc20543a6a246202a>
- gnomeExtensions.night-light-slider <https://gist.github.com/2b9e12a2731e6b473f2f17b98811ac21>
- gnomeExtensions.overview-improved <https://gist.github.com/ca0dc359e8edc2e940024ecf70ba6fc6>
- gnomeExtensions.panel-favorites <https://gist.github.com/49db3cebd30540015f06427348536a17>
- gnomeExtensions.panel-scroll <https://gist.github.com/f95fccd63657ac60d2fec5d24d1f8c15>
- gnomeExtensions.persian-calendar <https://gist.github.com/32b64bad7c0b37b9695a21342ace248a>
- gnomeExtensions.pixel-saver <https://gist.github.com/c1bf9a63b8b9a46dffb5bc3737199831>
- gnomeExtensions.places-status-indicator <https://gist.github.com/525fbd0f7a3095646d0d91b8a96f8ee2>
- gnomeExtensions.random-wallpaper <https://gist.github.com/02f7d59379b4396ddd3f55e7c77696d4>
- gnomeExtensions.removable-drive-menu <https://gist.github.com/8d86a1669ab9e8d57274f093ed379e67>
- gnomeExtensions.run-or-raise <https://gist.github.com/f7b3e79aac8715bbb3cb8d5db3f3143c>
- gnomeExtensions.screen-word-translate <https://gist.github.com/2623a0ec34b72fa661090cdccbe95a61>
- gnomeExtensions.screenshot-window-sizer <https://gist.github.com/75e8323d01bd72d0d9e8374c5669b752>
- gnomeExtensions.settingscenter <https://gist.github.com/1ab7d19d52d26052e8bdb2af3eada6c8>
- gnomeExtensions.shu-zhi <https://gist.github.com/6b283be659c353e8ae56688587260d7b>
- gnomeExtensions.simple-net-speed <https://gist.github.com/ce0be3d1e50783d8f954b4bfcbaff75f>
- gnomeExtensions.snowy <https://gist.github.com/9ead6f8184bb5107ba117d5f1b7425b9>
- gnomeExtensions.soft-brightness <https://gist.github.com/24b1de4759448c9b91df5e1b0a948fe2>
- gnomeExtensions.ss-subscriber <https://gist.github.com/614b2c6c206905001b9ead6abb38d0ce>
- gnomeExtensions.ssh-search-provider-reborn <https://gist.github.com/a853f59eb67883f8b6d33c68324d26af>
- gnomeExtensions.switch-workspace <https://gist.github.com/086e9118c33c24a8415c235474e44f28>
- gnomeExtensions.syncthing-indicator <https://gist.github.com/99cf3d9e779adccd555f3e8e8c908eb8>
- gnomeExtensions.system-action-hibernate <https://gist.github.com/4b4b657447f5bfc8f60785fdeee18e0b>
- gnomeExtensions.task-widget <https://gist.github.com/0ed5a979df6df8b6bf7bf0d2b9fe0aa3>
- gnomeExtensions.tiling-assistant <https://gist.github.com/2b1c1106c5c27f60f5b45e2a98258c55>
- gnomeExtensions.todotxt <https://gist.github.com/99777679b93f7b94d98d4e785a1b1f74>
- gnomeExtensions.transparent-window <https://gist.github.com/1b8c41ceb82a5e6f725356710174cf52>
- gnomeExtensions.tweaks-in-system-menu <https://gist.github.com/c2c0a5dba4cca118093b1e33f4848184>
- gnomeExtensions.unblank <https://gist.github.com/794b9073a2c176a8ca3bb30fb980fc6d>
- gnomeExtensions.unlock-dialog-background <https://gist.github.com/204a531d0c8a868181aa0898d0708164>
- gnomeExtensions.user-themes <https://gist.github.com/2913536031df8539a6ffb9015b87f2c2>
- gnomeExtensions.user-themes-x <https://gist.github.com/766d852509553a0280e4ad17d6d8730e>
- gnomeExtensions.utcclock <https://gist.github.com/5004c8d875a295a697c0ff7bb30ebf74>
- gnomeExtensions.wandering-pixel <https://gist.github.com/15ac01a3093e94a72fdbbdc29ba3ff73>
- gnomeExtensions.weeks-start-on-monday-again <https://gist.github.com/bfc8d05383524155149ddfb916f1dcdf>
- gnomeExtensions.window-list <https://gist.github.com/1745a7f4957b10fe63bd9ec054a06021>
- gnomeExtensions.windownavigator <https://gist.github.com/07da86d99faa606899ac381139a2887e>
- gnomeExtensions.workspace-indicator <https://gist.github.com/a811f2088f262a80211858a309496ae6>
- gnomeExtensions.workspace-indicator-2 <https://gist.github.com/39324d15f438339ef7bcb3a8651488cc>
- gnomeExtensions.x11-gestures <https://gist.github.com/f2a3692527ddca17a41ad6d6500c6033>

  6 packages skipped due to time constraints:

- gnomeExtensions.big-avatar
- gnomeExtensions.bitcoin-markets
- gnomeExtensions.bottom-panel
- gnomeExtensions.click-to-close-overview
- gnomeExtensions.jetbrains-search-provider
- gnomeExtensions.spotify-artwork-fixer

  215 packages built successfully:

- gnomeExtensions.activities-icons
- gnomeExtensions.activities-menu-for-apps-and-windows
- gnomeExtensions.activity-app-launcher
- gnomeExtensions.add-to-desktop
- gnomeExtensions.adwaita-theme-switcher
- gnomeExtensions.airpods-battery-status
- gnomeExtensions.all-ip-addresses
- gnomeExtensions.always-show-titles-in-overview
- gnomeExtensions.animation-tweaks
- gnomeExtensions.app-grid-tweaks
- gnomeExtensions.app-switcher-current-workspace-first
- gnomeExtensions.application-view-text
- gnomeExtensions.application-volume-mixer
- gnomeExtensions.arc-menu
- gnomeExtensions.ascii-emoji-buckets
- gnomeExtensions.audio-output-switcher
- gnomeExtensions.auto-select-headset
- gnomeExtensions.azan-islamic-prayer-times
- gnomeExtensions.backslide
- gnomeExtensions.battery-time-percentage-compact
- gnomeExtensions.binaryclock
- gnomeExtensions.bluetooth-battery
- gnomeExtensions.blur-my-shell
- gnomeExtensions.blur-provider
- gnomeExtensions.bottompanel
- gnomeExtensions.bowser-gnome-extension
- gnomeExtensions.break-reminder
- gnomeExtensions.brightness-control-using-ddcutil
- gnomeExtensions.brightness-panel-menu-indicator
- gnomeExtensions.bubblemail
- gnomeExtensions.calculator-button
- gnomeExtensions.cleaner-overview
- gnomeExtensions.cmus-status
- gnomeExtensions.color-app-menu-icon
- gnomeExtensions.corona-tracker
- gnomeExtensions.coverflow-alt-tab
- gnomeExtensions.cpu-power-governor
- gnomeExtensions.cpu-power-manager
- gnomeExtensions.custom-3-finger-gestures
- gnomeExtensions.deja-dup-backup-button
- gnomeExtensions.denon-avr-controler
- gnomeExtensions.desk-changer
- gnomeExtensions.desktop-icons
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.dim-on-battery-power
- gnomeExtensions.disable-unredirect-fullscreen-windows
- gnomeExtensions.disable-workspace-switch-animation
- gnomeExtensions.dismiss-notifications-on-right-click
- gnomeExtensions.display-switcher
- gnomeExtensions.distinct-windows
- gnomeExtensions.downfall
- gnomeExtensions.draw-on-you-screen
- gnomeExtensions.drop-down-terminal-x
- gnomeExtensions.duckduckgo-search-provider
- gnomeExtensions.easy-docker-containers
- gnomeExtensions.executor
- gnomeExtensions.extensions-sync
- gnomeExtensions.eye-and-mouse-extended
- gnomeExtensions.favorites-only-dash
- gnomeExtensions.files-view
- gnomeExtensions.floating-dock
- gnomeExtensions.floating-dock-2
- gnomeExtensions.fly-pie
- gnomeExtensions.fnlock-switch-thinkpad-compact-usb-keyboard
- gnomeExtensions.focus
- gnomeExtensions.force-quit
- gnomeExtensions.fully-transparent-top-bar
- gnomeExtensions.fuzzy-clock
- gnomeExtensions.generic-monitor
- gnomeExtensions.get-out-of-the-way
- gnomeExtensions.github-notifications
- gnomeExtensions.gitlab-extension
- gnomeExtensions.gnome-trash
- gnomeExtensions.gnomesome
- gnomeExtensions.gnordvpn-local
- gnomeExtensions.gtile
- gnomeExtensions.guillotine
- gnomeExtensions.hack
- gnomeExtensions.harddisk-led
- gnomeExtensions.hibernate-status-button
- gnomeExtensions.hide-dash
- gnomeExtensions.hide-dash-forked
- gnomeExtensions.hide-minimized
- gnomeExtensions.hide-panel
- gnomeExtensions.hide-top-bar
- gnomeExtensions.horizontal-workspaces
- gnomeExtensions.hotel-manager
- gnomeExtensions.hplip-menu
- gnomeExtensions.ibus-font-setting
- gnomeExtensions.icinga-checker
- gnomeExtensions.improved-workspace-indicator
- gnomeExtensions.intel-gpu-indicator
- gnomeExtensions.internet-radio
- gnomeExtensions.internet-speed-meter
- gnomeExtensions.ip-finder
- gnomeExtensions.kaskadeur
- gnomeExtensions.keep-awake
- gnomeExtensions.keyboard-modifiers-status
- gnomeExtensions.keypad-tiling
- gnomeExtensions.kitsch
- gnomeExtensions.krypto
- gnomeExtensions.looking-glass-button
- gnomeExtensions.lunar-calendar
- gnomeExtensions.mailnag
- gnomeExtensions.maximize-to-empty-workspace
- gnomeExtensions.maximize-to-workspace-with-history
- gnomeExtensions.middle-click-to-close-in-overview
- gnomeExtensions.minimalist-calendar-2
- gnomeExtensions.minimalist-calendar-3
- gnomeExtensions.minimize-all
- gnomeExtensions.mmod-panel
- gnomeExtensions.multi-monitors-add-on
- gnomeExtensions.mute-spotify-ads
- gnomeExtensions.myhiddentopbar
- gnomeExtensions.network-speed
- gnomeExtensions.no-title-bar-forked
- gnomeExtensions.nordvpn-connect
- gnomeExtensions.notejot-button
- gnomeExtensions.notes
- gnomeExtensions.nothing-to-say
- gnomeExtensions.notification-centerselenium-h
- gnomeExtensions.notification-timeout
- gnomeExtensions.nvidia-gpu-stats-tool
- gnomeExtensions.on-screen-keyboard-button
- gnomeExtensions.one-drive
- gnomeExtensions.openweather
- gnomeExtensions.optimus-manager-indicator
- gnomeExtensions.overview-full-bright
- gnomeExtensions.overview-navigation
- gnomeExtensions.panel-icons
- gnomeExtensions.panel-osd
- gnomeExtensions.panel-world-clock-lite
- gnomeExtensions.persistent-email-notifications
- gnomeExtensions.personalize
- gnomeExtensions.pi-hole
- gnomeExtensions.ping-indicator
- gnomeExtensions.podman-as-docker
- gnomeExtensions.printers
- gnomeExtensions.put-windows
- gnomeExtensions.quake-mode
- gnomeExtensions.quicklists
- gnomeExtensions.rdesktop-launcher
- gnomeExtensions.refresh-wifi-connections
- gnomeExtensions.reminder-alarm-clock
- gnomeExtensions.remove-alttab-delay-v2
- gnomeExtensions.remove-app-menu
- gnomeExtensions.reorder-workspaces
- gnomeExtensions.resource-monitor
- gnomeExtensions.right-click-down
- gnomeExtensions.rounded-corners
- gnomeExtensions.runcat
- gnomeExtensions.scanlines-effect
- gnomeExtensions.screenshot-directory
- gnomeExtensions.screenshot-locations
- gnomeExtensions.screenshot-tool
- gnomeExtensions.sensory-perception
- gnomeExtensions.sermon
- gnomeExtensions.shamsi-calendar
- gnomeExtensions.shelltile
- gnomeExtensions.shortcuts
- gnomeExtensions.show-application-view-when-workspace-empty
- gnomeExtensions.show-applications-instead-of-overview
- gnomeExtensions.show-desktop-button
- gnomeExtensions.showtime
- gnomeExtensions.showtime-horizontal
- gnomeExtensions.simple-monitor
- gnomeExtensions.simple-task-bar
- gnomeExtensions.snap-manager
- gnomeExtensions.snow
- gnomeExtensions.status-area-horizontal-spacing
- gnomeExtensions.sticky-r-terminal
- gnomeExtensions.sticky-terminal
- gnomeExtensions.stocks-extension
- gnomeExtensions.switch-focus-type
- gnomeExtensions.switch-two-layouts
- gnomeExtensions.switcher
- gnomeExtensions.synaptic-button
- gnomeExtensions.system-menu
- gnomeExtensions.taskbar-updated
- gnomeExtensions.text-translator
- gnomeExtensions.the-circles-desktop-widget
- gnomeExtensions.three-finger-window-move
- gnomeExtensions.time
- gnomeExtensions.tocuhpad-window-switcher
- gnomeExtensions.toggle-alacritty
- gnomeExtensions.toggle-night-light
- gnomeExtensions.top-bar-visuals-transparent-and-blur
- gnomeExtensions.top-indicator-app
- gnomeExtensions.topiconsfix
- gnomeExtensions.transcodeappsearch
- gnomeExtensions.translate-indicator
- gnomeExtensions.transparent-shell
- gnomeExtensions.transparent-top-bar
- gnomeExtensions.transparent-top-bar-adjustable-transparency
- gnomeExtensions.transparent-top-panel
- gnomeExtensions.transparent-window-moving
- gnomeExtensions.trash
- gnomeExtensions.tray-icons
- gnomeExtensions.tray-icons-reloaded
- gnomeExtensions.unity-like-app-switcher
- gnomeExtensions.unix-timestamp-clock
- gnomeExtensions.vitals
- gnomeExtensions.volume-mixer
- gnomeExtensions.vpnstatus-indicator
- gnomeExtensions.wacom-indicator
- gnomeExtensions.window-is-ready-notification-remover
- gnomeExtensions.window-search-provider
- gnomeExtensions.window-session-manager
- gnomeExtensions.window-switcher-current-workspace-first
- gnomeExtensions.windowoverlay-icons
- gnomeExtensions.worksets
- gnomeExtensions.workspaces-bar
- gnomeExtensions.workspaces-thumbnails-applet
- gnomeExtensions.yaru-remix-theme-toggle
- gnomeExtensions.zilence

  2 suggestions:

- warning: unused-argument

Unused argument: `name`.
Near pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix:8:7:
```
  |
8 |     , name
  |       ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix:1:3:
```
  |
1 | { pkgs, lib, stdenv, fetchurl, unzip }:
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
