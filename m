From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highlight: 3.60 -> 4.0
Date: Wed, 28 Apr 2021 17:48:49 +0000
Message-ID: <121052.c828654183@nixpkgs.nixlore.dev>
In-Reply-To: <121052@nixpkgs.nixlore.dev>
References: <121052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121052#issuecomment-828654183
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121052` at ee44c2a9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  1 package failed to build:

- public-inbox <https://gist.github.com/2dbd9d1fb7e5f2cca27adefd13af83b2>

  24 packages built successfully:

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
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- highlight
- ikiwiki
- rep (kakounePlugins.rep)
- pantheon.elementary-session-settings
- ranger
- udiskie

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121052` at ee44c2a9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  1 package failed to build:

- public-inbox <https://gist.github.com/ceb70d310fb5b13175680c2524b521c5>

  30 packages built successfully:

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
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- highlight
- ikiwiki
- rep (kakounePlugins.rep)
- luksmeta
- pantheon.elementary-session-settings
- ranger
- tang
- udiskie

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
