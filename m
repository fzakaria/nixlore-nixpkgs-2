From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texi2html: Fix cross-platform build
Date: Wed, 13 Jan 2021 10:49:11 +0000
Message-ID: <97093.c759367758@nixpkgs.nixlore.dev>
In-Reply-To: <97093@nixpkgs.nixlore.dev>
References: <97093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97093#issuecomment-759367758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 97093` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- spring: log https://termbin.com/jxy1 <https://termbin.com/jxy1>
- springLobby: log was empty

35 packages built:

- adapta-gtk-theme
- asciidoc-full
- asciidoc-full-with-plugins
- btrbk
- ccache
- ccacheStdenv
- ccacheWrapper
- chrome-gnome-shell
- clevis
- denemo
- disorderfs
- frescobaldi
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- herbstluftwm
- knightos-genkfs
- knightos-kimg
- knightos-mkrom
- knightos-mktiupgrade
- lilypond
- lilypond-unstable
- lilypond-with-fonts
- luksmeta
- pantheon.elementary-session-settings
- rep
- solfege
- tang
- texi2html
- udiskie
