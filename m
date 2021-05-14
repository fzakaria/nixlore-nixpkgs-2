From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highlight: 4.0 -> 4.1
Date: Fri, 14 May 2021 23:20:59 +0000
Message-ID: <123044.c841546723@nixpkgs.nixlore.dev>
In-Reply-To: <123044@nixpkgs.nixlore.dev>
References: <123044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123044#issuecomment-841546723
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123044` at c7c4ebd0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  1 package failed to build:

- public-inbox <https://gist.github.com/947df2f99e571a3bb677c09d67925ce1>

  25 packages built successfully:

- adapta-gtk-theme
- almanah
- asciidoc-full
- asciidoc-full-with-plugins
- btrbk
- ccache
- ccacheStdenv
- chrome-gnome-shell
- disorderfs
- evolution
- evolution-ews
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- highlight
- ikiwiki
- rep (kakounePlugins.rep)
- pantheon.elementary-session-settings
- phosh
- ranger
- udiskie

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123044` at c7c4ebd0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  1 package failed to build:

- public-inbox <https://gist.github.com/98fc19b3f5a6ced11f8a97c77485c627>

  31 packages built successfully:

- adapta-gtk-theme
- almanah
- asciidoc-full
- asciidoc-full-with-plugins
- btrbk
- ccache
- ccacheStdenv
- ccacheWrapper
- chrome-gnome-shell
- clevis
- disorderfs
- evolution
- evolution-ews
- evolutionWithPlugins
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- highlight
- ikiwiki
- rep (kakounePlugins.rep)
- luksmeta
- pantheon.elementary-session-settings
- phosh
- ranger
- tang
- udiskie

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
