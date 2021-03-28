From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] pythonPackages.lxml: 4.6.2 -> 4.6.3, addressing CVE-2021-28957
Date: Sun, 28 Mar 2021 14:29:23 +0000
Message-ID: <117884.c808904598@nixpkgs.nixlore.dev>
In-Reply-To: <117884@nixpkgs.nixlore.dev>
References: <117884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117884#issuecomment-808904598
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117884` at 6b15b380 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  459 packages marked as broken and skipped:

- Literate
- adobe-reader
- agdaPackages.iowa-stdlib
- aldor
- aliceml
- alliance
- amsn
- appleseed
- arora
- autotrace
- ...

  9968 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- MMA
- OVMF
- OVMF-CSM
- OVMF-secureBoot
- R
- SDL
- SDL2
- ...

  17 packages built successfully:

- dejavu_fonts
- desktop-file-utils
- fontconfig
- gd
- glib (gnome2.glib ,gnome3.glib)
- gtk-doc (gnome2.gtkdoc)
- gnome2.libIDL
- gts
- libva-minimal
- libvisual
- python38Packages.fontforge
- python38Packages.lxml
- shared-mime-info
- wayland
- wayland-protocols
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

--------

Result of `nixpkgs-review pr 117884` at 6b15b380 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  571 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- agdaPackages.iowa-stdlib
- aldor
- alliance
- ams-lv2
- amsn
- anki
- ankisyncd
- apfelgrid
- ...

  8423 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- MMA
- OVMF
- OVMF-secureBoot
- R
- SDL
- SDL2
- SDL2_gfx
- ...

  16 packages built successfully:

- desktop-file-utils
- fontconfig
- gd
- glib (gnome2.glib ,gnome3.glib)
- gtk-doc (gnome2.gtkdoc)
- gts
- libva-minimal
- libvisual
- python38Packages.et_xmlfile
- python38Packages.fontforge
- python38Packages.lxml
- shared-mime-info
- wayland
- wayland-protocols
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft
