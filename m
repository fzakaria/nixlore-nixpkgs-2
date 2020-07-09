From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: 1.64.3 -> 1.64.4
Date: Thu, 09 Jul 2020 22:06:30 +0000
Message-ID: <92772.r446001150@nixpkgs.nixlore.dev>
In-Reply-To: <92772@nixpkgs.nixlore.dev>
References: <92772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92772#pullrequestreview-446001150
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commit LGTM
* [x] Builds via ``nix-review pr 92772``
NOTE: both broken are broken on ``master``.

```
https://github.com/NixOS/nixpkgs/pull/92772
2 packages failed to build:
haskellPackages.gi-ostree pantheon.appcenter

35 packages built:
adapta-gtk-theme chrome-gnome-shell discover flatpak flatpak-builder gjs gnome-builder gnome3.anjuta gnome3.gnome-books gnome3.gnome-characters gnome3.gnome-control-center gnome3.gnome-documents gnome3.gnome-maps gnome3.gnome-session gnome3.gnome-shell gnome3.gnome-software gnome3.gnome-sound-recorder gnome3.gnome-terminal gnome3.gnome-tweaks gnome3.gnome-weather gnome3.gpaste gnome3.polari gnome3.pomodoro gnome3.sushi gnomeExtensions.drop-down-terminal gnomeExtensions.gsconnect gtkpod malcontent-ui minishift ostree pantheon.elementary-session-settings pantheon.sideload rpm-ostree xdg-desktop-portal xdg-desktop-portal-gtk
````

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
