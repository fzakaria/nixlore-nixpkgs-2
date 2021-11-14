From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scdoc: 1.11.1 -> 1.11.2
Date: Sun, 14 Nov 2021 10:23:54 +0000
Message-ID: <145894.c968263295@nixpkgs.nixlore.dev>
In-Reply-To: <145894@nixpkgs.nixlore.dev>
References: <145894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145894#issuecomment-968263295
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
78 packages updated:
aerc alpine-make-vm-image apk-tools bat-extras-prettybat cage cagebreak coretoppings dwl fcft fetchutils-unstable fnott foot fuzzel gmni-unstable gmnisrv-unstable gmnitohtml greetd grim grimshot gtkgreet hikari ijq kanshi kile-wl-unstable kiln labwc lavalauncher maddy mako mpris-scrobbler nvimpager nwg-launchers nwg-panel poweralertd python3.8-loo-py python3.8-pywlroots python3.9-loo-py python3.9-pywlroots qt-video-wlr qtile river scdoc (1.11.1 → 1.11.2) seatd seatd senpai-unstable shfmt slurp soju swappy sway sway-unwrapped swaybg swayidle swaylock swaylock-effects swaylock-fancy-unstable tinywl vala-language-server waybar waybox-unstable wayfire wayfire waypipe-unstable wayvnc wcm wcm wev wf-recorder wf-shell wio wlogout wlrctl wlroots wlsunset wob xdg-desktop-portal-wlr yambar yambar

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/michael/.cache/nixpkgs-review/rev-4176bd2a4528ac802fa7dd6c97ce8728538e46e2/build.nix
77 packages built:
CuboCore.coretoppings aerc alpine-make-vm-image apk-tools bat-extras.prettybat cage cagebreak dwl fcft fetchutils fnott foot fuzzel gmni gmnisrv gmnitohtml greetd.greetd greetd.gtkgreet grim hikari ijq kanshi kile-wl kiln labwc lavalauncher seatd maddy mako mpris-scrobbler nvimpager nwg-launchers nwg-panel poweralertd python38Packages.loo-py python38Packages.pywlroots python39Packages.loo-py python39Packages.pywlroots qt-video-wlr qtile river scdoc senpai shfmt slurp soju swappy sway sway-contrib.grimshot sway-unwrapped swaybg swayidle swaylock swaylock-effects swaylock-fancy tinywl vala-language-server waybar waybox wayfire wayfireApplications-unwrapped.wayfire wayfireApplications-unwrapped.wayfirePlugins.wf-shell wayfireApplications-unwrapped.wcm waypipe wayvnc wcm wev wf-recorder wio wlogout wlrctl wlroots wlsunset wob xdg-desktop-portal-wlr yambar yambar-wayland
```
