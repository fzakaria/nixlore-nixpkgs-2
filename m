From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.mutter: WIP: Revert commit causing focus issue
Date: Sat, 27 May 2023 15:40:41 +0000
Message-ID: <234440.c1565526981@nixpkgs.nixlore.dev>
In-Reply-To: <234440@nixpkgs.nixlore.dev>
References: <234440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234440#issuecomment-1565526981
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not so bad:

```
x86_64-linux	adapta-gtk-theme
x86_64-linux	budgie.budgie-control-center
x86_64-linux	budgie.budgie-desktop
x86_64-linux	budgie.budgie-desktop-with-plugins
x86_64-linux	budgie.budgie-gsettings-overrides
x86_64-linux	budgiePlugins.budgie-analogue-clock-applet
x86_64-linux	budgiePlugins.budgie-user-indicator-redux
x86_64-linux	cinnamon.cinnamon-gsettings-overrides
x86_64-linux	gnome-browser-connector
x86_64-linux	gnomeExtensions.easyScreenCast
x86_64-linux	gnomeExtensions.gsconnect
x86_64-linux	gnomeExtensions.system-monitor
x86_64-linux	gnome.gnome-control-center
x86_64-linux	gnome.gnome-session
x86_64-linux	gnome.gnome-shell
x86_64-linux	gnome.gnome-terminal
x86_64-linux	gnome.gnome-tweaks
x86_64-linux	gnome.gpaste
x86_64-linux	gnome.mutter
x86_64-linux	gnome.nixos-gsettings-overrides
x86_64-linux	mojave-gtk-theme
x86_64-linux	pantheon.elementary-session-settings
x86_64-linux	phoc
x86_64-linux	phosh
x86_64-linux	phosh-mobile-settings
x86_64-linux	vimix-gtk-themes
x86_64-linux	whitesur-gtk-theme
```

Relevant for me:

```
x86_64-linux	gnomeExtensions.easyScreenCast
x86_64-linux	gnomeExtensions.gsconnect
x86_64-linux	gnomeExtensions.system-monitor
x86_64-linux	gnome.gnome-control-center
x86_64-linux	gnome.gnome-session
x86_64-linux	gnome.gnome-shell
x86_64-linux	gnome.gnome-terminal
x86_64-linux	gnome.gnome-tweaks
x86_64-linux	gnome.mutter
x86_64-linux	gnome.nixos-gsettings-overrides
```
