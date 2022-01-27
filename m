From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] flatpak: 1.12.2 -> 1.12.4
Date: Thu, 27 Jan 2022 23:45:32 +0000
Message-ID: <157062.r865557353@nixpkgs.nixlore.dev>
In-Reply-To: <157062@nixpkgs.nixlore.dev>
References: <157062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157062#pullrequestreview-865557353
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 157062 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover    18 packages built:

- flatpak
- flatpak-builder
- gnome-builder
- gnome.gnome-software
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- malcontent-ui
- pantheon.appcenter
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.sideload
- pantheon.switchboard-plug-applications
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- vala-language-server
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
