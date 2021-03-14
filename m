From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evolution-data-server: enable phone number support
Date: Sun, 14 Mar 2021 00:37:57 +0000
Message-ID: <115123.c798808518@nixpkgs.nixlore.dev>
In-Reply-To: <115123@nixpkgs.nixlore.dev>
References: <115123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115123#issuecomment-798808518
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

geary [failed](https://hydra.nixos.org/build/138909283) in hydra too.

Result of `nixpkgs-review pr 115123` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- xmonad_log_applet

  1 package failed to build:

- gnome3.geary

  43 packages built:

- adapta-gtk-theme
- almanah
- bubblemail
- calls
- chrome-gnome-shell
- dropbox-cli
- elementary-planner
- empathy (gnome3.empathy)
- evolution
- evolution-data-server (gnome3.evolution-data-server ,gnome3.evolution_data_server)
- evolution-ews
- evolutionWithPlugins
- folks (gnome3.folks)
- gnome-photos (gnome3.gnome-photos)
- gnome3.bijiben (gnome3.gnome-notes)
- gnome3.file-roller
- gnome3.gnome-applets
- gnome3.gnome-boxes
- gnome3.gnome-calendar
- gnome3.gnome-contacts
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-flashback
- gnome3.gnome-maps
- gnome3.gnome-panel
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-todo
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share
- gnome3.nautilus
- gnome3.nautilus-python
- gnome3.pomodoro
- tracker-miners (gnome3.tracker-miners)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
