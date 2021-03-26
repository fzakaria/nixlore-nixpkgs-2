From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] gnome3.gnome-autoar: 0.3.0 -> 0.3.1
Date: Fri, 26 Mar 2021 09:03:46 +0000
Message-ID: <117670.c808054231@nixpkgs.nixlore.dev>
In-Reply-To: <117670@nixpkgs.nixlore.dev>
References: <117670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117670#issuecomment-808054231
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117670` at 50dda39f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages skipped due to time constraints:

- adapta-gtk-theme
- chrome-gnome-shell
- deja-dup
- empathy (gnome3.empathy)
- gnome-recipes
- gnome3.cheese
- gnome3.file-roller
- gnome3.gnome-contacts
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-session (gnome3.gnome_session)
- ...

  1 package built successfully:

- gnome3.gnome-autoar

  1 suggestion:

- warning: EvalError

Cannot evaluate attribute ‘gnome3.gnome-autoar’ in ‘/nix/store/a8gsciv4kvllwz4w9pjzg7qkq31zq9wp-nixpkgs’.

--------

Result of `nixpkgs-review pr 117670` at 50dda39f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- dropbox-cli

  23 packages built successfully:

- adapta-gtk-theme
- chrome-gnome-shell
- deja-dup
- empathy (gnome3.empathy)
- gnome-recipes
- gnome3.cheese
- gnome3.file-roller
- gnome3.gnome-autoar
- gnome3.gnome-contacts
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share
- gnome3.nautilus
- gnome3.nautilus-python
- gnome3.pomodoro
- gnome3.totem
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts

  1 suggestion:

- warning: EvalError

Cannot evaluate attribute ‘gnome3.gnome-autoar’ in ‘/nix/store/a8gsciv4kvllwz4w9pjzg7qkq31zq9wp-nixpkgs’.
