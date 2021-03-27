From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.lxml: 4.6.2 -> 4.6.3, addressing CVE-2021-28957
Date: Sat, 27 Mar 2021 14:49:28 +0000
Message-ID: <117788.c808744485@nixpkgs.nixlore.dev>
In-Reply-To: <117788@nixpkgs.nixlore.dev>
References: <117788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117788#issuecomment-808744485
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117788` at 7b1807e8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  742 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  19089 packages skipped due to time constraints:

- AusweisApp2
- EBTKS
- EmptyEpsilon
- Fabric
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- OVMF-CSM
- OVMF-secureBoot
- ...

  21 packages built successfully:

- cryptsetup
- desktop-file-utils
- fontconfig
- gd
- glib (gnome2.glib ,gnome3.glib)
- gtk-doc (gnome2.gtkdoc)
- gts
- hidapi
- libfido2
- libusb1
- libva-minimal
- lvm2
- openssh
- python38Packages.fontforge
- python38Packages.lxml
- shared-mime-info
- systemdMinimal
- wayland
- wayland-protocols
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

--------

Result of `nixpkgs-review pr 117788` at 7b1807e8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  838 packages marked as broken and skipped:

- OVMF-CSM
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- alliance
- ams-lv2
- amule
- ...

  17151 packages skipped due to time constraints:

- AusweisApp2
- EBTKS
- EmptyEpsilon
- Fabric
- MIDIVisualizer
- MMA
- OVMF
- OVMF-secureBoot
- R
- SDL
- ...

  21 packages built successfully:

- cryptsetup
- fontconfig
- gd
- glib (gnome2.glib ,gnome3.glib)
- gtk-doc (gnome2.gtkdoc)
- gts
- hidapi
- libfido2
- libusb1
- libva-minimal
- lvm2
- openssh
- python38Packages.et_xmlfile
- python38Packages.fontforge
- python38Packages.lxml
- shared-mime-info
- systemdMinimal
- wayland
- wayland-protocols
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft
