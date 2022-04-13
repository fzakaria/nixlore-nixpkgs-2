From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 ignore theme change using gsettings
Date: Wed, 13 Apr 2022 18:19:08 +0000
Message-ID: <168485.c1098348728@nixpkgs.nixlore.dev>
In-Reply-To: <168485@nixpkgs.nixlore.dev>
References: <168485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168485#issuecomment-1098348728
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides GTK4 working and not GTK3, do you know if this combination of Gtk3 + sway ever worked in other Linux distributions?

IIRC I had to setup an xsettings daemon for Gtk3 applications (either running under Wayland or X11) to pick up the theme switch.
