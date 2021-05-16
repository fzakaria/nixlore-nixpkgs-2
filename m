From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.0.11-9 -> 7.0.11-12
Date: Sun, 16 May 2021 12:17:53 +0000
Message-ID: <123225.c841809528@nixpkgs.nixlore.dev>
In-Reply-To: <123225@nixpkgs.nixlore.dev>
References: <123225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123225#issuecomment-841809528
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123225` at 0787e788 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- asymptote
- autotrace
- devede
- gnome.gnome-documents
- gopro
- invoice2data
- photoflow
- scribus
- split2flac
- spring
- ...

  1 package failed to build:

- natron <https://gist.github.com/b3d927680cb6ca006ab8d7622614caa1>

  93 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- awesome (awesome-4-0)
- beets
- bibata-cursors
- bibata-cursors-translucent
- ...

  88 packages built successfully:

- almanah
- asc-key-to-qr-code-gif
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- betterlockscreen
- blockhash
- brasero
- brasero-original
- cd-hit
- chafa
- cuneiform
- dmtx-utils
- docbook2odf
- dvd-slideshow
- dvdauthor
- dvdbackup
- evolution
- fbida
- fgallery
- fontpreview
- foxtrotgps
- fped
- freedroid
- frescobaldi
- gnome.gdm
- gnome.gnome-panel
- goattracker
- goattracker-stereo
- hello-wayland
- i3lock-fancy
- i3lock-pixeled
- imagemagick
- imagemagickBig
- imagemagick_light
- ldgallery
- libpst
- libwmf
- lilypond
- mate.caja-extensions
- mediainfo-gui
- megapixels
- multilockscreen
- netbeans
- noteshrink
- optar
- paperwork
- pdf-redact-tools
- pdf2odt
- pdfsandwich
- perl530Packages.Gtk3ImageView
- perl530Packages.PerlMagick
- perl532Packages.Gtk3ImageView
- perl532Packages.PerlMagick
- portmod
- pqiv
- protonvpn-gui
- pstoedit
- python38Packages.SQLAlchemy-ImageAttach
- python38Packages.Wand
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pyocr
- python38Packages.pyvips
- pywal (python38Packages.pywal)
- python39Packages.SQLAlchemy-ImageAttach
- python39Packages.Wand
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.pyocr
- python39Packages.pyvips
- python39Packages.pywal
- recoverjpeg
- shutter
- solfege
- sound-juicer
- stm32cubemx
- swaylock-fancy
- t-rec
- tango-icon-theme
- timelapse-deflicker
- ttygif
- variety
- vips
- wpgtk
- wv
- xfce.xfce4icontheme (xfce.xfce4-icon-theme)
- zbar

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123225` at 0787e788 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- autotrace
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome.gnome-documents
- hhvm
- invoice2data
- scribus
- spring
- ...

  128 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- asymptote
- authenticator
- awesome (awesome-4-0)
- beets
- ...

  112 packages built successfully:

- almanah
- asc-key-to-qr-code-gif
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- betterlockscreen
- blockhash
- brasero
- brasero-original
- cd-hit
- chafa
- cuneiform
- devede
- dmtx-utils
- docbook2odf
- dvd-slideshow
- dvdauthor
- dvdbackup
- evolution
- evolution-ews
- evolutionWithPlugins
- fbida
- fgallery
- fontpreview
- foxtrotgps
- fped
- freedroid
- frescobaldi
- gnome.gdm
- gnome.gnome-initial-setup
- goattracker
- goattracker-stereo
- gopro
- hello-wayland
- i3lock-fancy
- i3lock-pixeled
- imagemagick
- imagemagickBig
- imagemagick_light
- ldgallery
- ledger-live-desktop
- libpst
- libwmf
- lilypond
- mastodon
- mate.caja-extensions
- mate.caja-with-extensions
- mediainfo-gui
- megapixels
- multilockscreen
- natron
- netbeans
- nixos-icons
- noteshrink
- numworks-epsilon
- optar
- paperless
- paperwork
- pdf-redact-tools
- pdf2odt
- pdfsandwich
- perl530Packages.Gtk3ImageView
- perl530Packages.PerlMagick
- perl532Packages.Gtk3ImageView
- perl532Packages.PerlMagick
- php73Extensions.imagick
- php74Extensions.imagick
- php80Extensions.imagick
- playonlinux
- portmod
- pqiv
- protonvpn-gui
- python38Packages.Wand
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pyocr
- python38Packages.pyvips
- pywal (python38Packages.pywal)
- python39Packages.Wand
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.pyocr
- python39Packages.pyvips
- python39Packages.pywal
- recoverjpeg
- ripcord
- rubyPackages.rmagick (rubyPackages_2_6.rmagick)
- rubyPackages.ruby-vips (rubyPackages_2_6.ruby-vips)
- rubyPackages_2_7.rmagick
- rubyPackages_2_7.ruby-vips
- rubyPackages_3_0.rmagick
- rubyPackages_3_0.ruby-vips
- shutter
- solfege
- soulseekqt
- stm32cubemx
- swaylock-fancy
- t-rec
- tango-icon-theme
- timelapse-deflicker
- tiv
- ttygif
- urn-timer
- vapoursynth
- variety
- vcs
- vips
- wpgtk
- wv
- xfce.xfce4icontheme (xfce.xfce4-icon-theme)
- xscast
- zbar
