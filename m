From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.24 -> 1.5.26
Date: Tue, 15 Mar 2022 04:20:23 +0000
Message-ID: <164105.r909642809@nixpkgs.nixlore.dev>
In-Reply-To: <164105@nixpkgs.nixlore.dev>
References: <164105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164105#pullrequestreview-909642809
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

test result LGTM, nixpkgs-review happy on x86_64-linux

Result of `nixpkgs-review pr 164105` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.kdeplasma-addons
- libsForQt512.plasma-desktop
- libsForQt514.kdeplasma-addons
- libsForQt514.plasma-desktop

  3 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  54 packages built:

- adapta-gtk-theme
- chrome-gnome-shell
- enlightenment.econnman
- enlightenment.ecrire
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- gnome.gnome-control-center
- gnome.gnome-flashback
- gnome.gnome-session
- gnome.gnome-shell
- gnome.gnome-terminal
- gnome.gnome-tweaks
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- haskellPackages.gi-ibus
- ibus
- ibus-engines.anthy
- ibus-engines.hangul
- ibus-engines.kkc
- ibus-engines.libpinyin
- ibus-engines.libthai
- ibus-engines.m17n
- ibus-engines.mozc
- ibus-engines.rime
- ibus-engines.table
- ibus-engines.table-chinese
- ibus-engines.table-others
- ibus-engines.typing-booster
- ibus-engines.typing-booster-unwrapped
- ibus-engines.uniemoji
- ibus-qt
- ibus-with-plugins
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- libsForQt5.plasma-desktop (libsForQt515.plasma-desktop ,plasma5Packages.plasma-desktop)
- mlterm
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-with-indicators
- phosh
- python310Packages.pythonefl
- python39Packages.pythonefl
- snippetpixie
- tests.trivial-builders.references
- vimix-gtk-themes
- whitesur-gtk-theme

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
