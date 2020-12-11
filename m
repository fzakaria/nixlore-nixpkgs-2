From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libhandy_1: init at 1.0.2 (backport)
Date: Fri, 11 Dec 2020 20:00:19 +0000
Message-ID: <106680.c743398046@nixpkgs.nixlore.dev>
In-Reply-To: <106680@nixpkgs.nixlore.dev>
References: <106680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106680#issuecomment-743398046
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` is still compiling on my system:

```
1 package added:
libhandy_0 (init at 0.0.13)

31 packages updated:
adapta-gtk-theme appcenter calls chrome-gnome-shell contrast elementary-greeter elementary-gsettings-desktop-schemas elementary-onboarding elementary-session-settings-unstable epiphany fractal geary gnome-calendar gnome-clocks gnome-contacts gnome-control-center gnome-notes gnome-podcasts gnome-session gnome-shell gnome-shell-extension-night-theme-switcher gnome-shell-gsconnect gnome-shell-pomodoro gnome-terminal gnome-tweaks libhandy (0.0.13 → 1.0.2) newsflash seahorse shortwave wingpanel wingpanel-applications-menu
```

but no failures are expected since this is only a package rename.
