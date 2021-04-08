From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2020.20210109 -> 20210408
Date: Thu, 08 Apr 2021 19:26:15 +0000
Message-ID: <118834.c816093724@nixpkgs.nixlore.dev>
In-Reply-To: <118834@nixpkgs.nixlore.dev>
References: <118834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118834#issuecomment-816093724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 118834` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages marked as broken and skipped:

- apostrophe
- python38Packages.pypandoc
- python39Packages.pypandoc
- spark
- spring
- springLobby

  3 packages failed to build and already failed to build on hydra master:

- eukleides: log was empty
- python38Packages.cnvkit: log was empty
- python39Packages.cnvkit: log was empty

96 packages built:

- R
- adapta-gtk-theme
- asciidoc-full
- asciidoc-full-with-plugins
- asymptote
- auctex
- autofs5
- btrbk
- ccache
- ccacheStdenv
- ccacheWrapper
- cddlib
- chrome-gnome-shell
- clevis
- dblatex
- dblatexFull
- denemo
- disorderfs
- dot2tex (python38Packages.dot2tex)
- dwarf-fortress-packages.dwarf-fortress-full
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
- dwarf-fortress-packages.dwarf-therapist-original
- eclib
- enblend-enfuse
- frescobaldi
- gfan
- giac
- giac-with-xcas
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gp2c
- herwig
- hugin
- ipe
- rep (kakounePlugins.rep)
- lcalc
- lilypond
- lilypond-with-fonts
- luksmeta
- manim
- mitscheme
- mitschemeX11
- modem-manager-gui
- ne
- nuweb
- openmolcas
- pantheon.elementary-session-settings
- pari
- perl530Packages.Po4a
- perl532Packages.Po4a
- polymake
- postgresqlPackages.plr (postgresql11Packages.plr)
- pynac
- python38Packages.cypari2
- python38Packages.cysignals
- python38Packages.fpylll
- python38Packages.pplpy
- rivet (python38Packages.rivet)
- python38Packages.rpy2
- python38Packages.sphinxcontrib-tikz
- python39Packages.cypari2
- python39Packages.cysignals
- python39Packages.dot2tex
- python39Packages.fpylll
- python39Packages.pplpy
- python39Packages.rivet
- python39Packages.rpy2
- python39Packages.sphinxcontrib-tikz
- rstudio
- rstudioWrapper
- sherpa
- singular
- skribilo
- solfege
- sssd
- sympow
- tang
- texlive.combined.scheme-basic
- texlive.combined.scheme-context
- texlive.combined.scheme-full
- texlive.combined.scheme-gust
- texlive.combined.scheme-infraonly
- texlive.combined.scheme-medium
- texlive.combined.scheme-minimal
- texlive.combined.scheme-small
- texlive.combined.scheme-tetex
- texmacs
- thepeg
- udiskie
- zettlr
