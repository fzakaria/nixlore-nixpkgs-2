From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [21.05] Staging next
Date: Tue, 25 May 2021 08:50:17 +0000
Message-ID: <124341.c847681734@nixpkgs.nixlore.dev>
In-Reply-To: <124341@nixpkgs.nixlore.dev>
References: <124341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124341#issuecomment-847681734
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124341` at 7e49e3ea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1664 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- SDL_sixel
- acl2
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- airtame
- ...

  30362 packages skipped due to time constraints:

- AMB-plugins
- AusweisApp2
- CHOWTapeModel
- CoinMP
- DisnixWebService
- EBTKS
- EmptyEpsilon
- FIL-plugins
- Fabric (python38Packages.Fabric)
- LAStools
- ...

  178 packages built successfully:

- atk (gnome.atk ,gnome2.atk)
- bison
- brotli
- cairo (gnome2.cairo)
- cryptsetup
- curlftpfs
- dav1d
- docbook2x
- docbook_xml_dtd_45
- epoxy
- fontconfig
- fribidi
- gd
- gdk-pixbuf
- gettext
- gfortran (gfortran9)
- gi-docgen
- gobject-introspection (gnome.gobject-introspection)
- pango (gnome2.pango)
- gnu-efi
- graphite2
- gsm
- harfbuzz
- isocodes
- itstool
- jpylyzer (python38Packages.jpylyzer)
- json-glib
- libcap
- libedit
- libevent
- libfido2
- libqrtr-glib
- libseccomp
- libtheora
- libtiff
- libusb1
- llvmPackages_8.libcxxabi
- lvm2
- lzip
- openjpeg
- openssh
- pciutils
- perl532Packages.CGIFast
- perl532Packages.FileListing
- perl532Packages.HTTPNegotiate
- perl532Packages.IOHTML
- python38Packages.Babel
- python38Packages.Mako
- python38Packages.appdirs
- python38Packages.astor
- python38Packages.async_generator
- python38Packages.backports-entry-points-selectable
- python38Packages.blinker
- python38Packages.brotli
- python38Packages.click
- python38Packages.django (python38Packages.django_2)
- python38Packages.entrypoints
- python38Packages.et_xmlfile
- python38Packages.execnet
- python38Packages.fixtures
- python38Packages.flake8
- python38Packages.freezegun
- python38Packages.gunicorn
- python38Packages.html5lib
- python38Packages.hyperlink
- python38Packages.idna
- python38Packages.intreehooks
- python38Packages.iso8601
- python38Packages.jdcal
- python38Packages.jinja2
- python38Packages.libevdev
- python38Packages.libxml2
- python38Packages.libxslt
- python38Packages.mccabe
- python38Packages.multidict
- python38Packages.munkres
- python38Packages.olefile
- python38Packages.openpyxl
- python38Packages.ordereddict
- python38Packages.pathpy
- python38Packages.pep517
- python38Packages.pickleshare
- python38Packages.pluggy
- python38Packages.psutil
- python38Packages.py-cpuinfo
- python38Packages.pyasn1-modules
- python38Packages.pycairo
- python38Packages.pycodestyle
- python38Packages.pydocstyle
- python38Packages.pygments
- python38Packages.pygobject3
- python38Packages.pylama
- python38Packages.pysocks
- python38Packages.pytest-asyncio
- python38Packages.pytest-benchmark
- python38Packages.pytest-flake8
- python38Packages.pytest-forked
- python38Packages.pytest-freezegun
- python38Packages.pytest-mock
- python38Packages.pytest-subtests
- python38Packages.pytest-timeout
- python38Packages.pytest-xdist (python38Packages.pytest_xdist)
- python38Packages.pytoml
- python38Packages.setuptools
- python38Packages.simplejson
- python38Packages.smartypants
- python38Packages.sphinxcontrib-websupport
- python38Packages.sqlparse
- python38Packages.tappy
- python38Packages.text-unidecode
- python38Packages.tomlkit
- python38Packages.typogrify
- python38Packages.urllib3
- python38Packages.yarl
- python39Packages.alabaster
- python39Packages.aniso8601
- python39Packages.astor
- python39Packages.async_generator
- python39Packages.backports-entry-points-selectable
- python39Packages.blinker
- python39Packages.click
- python39Packages.cloudpickle
- python39Packages.cycler
- python39Packages.et_xmlfile
- python39Packages.execnet
- python39Packages.flake8
- python39Packages.flaky
- python39Packages.flit-core
- python39Packages.freezegun
- python39Packages.gunicorn
- python39Packages.hyperlink
- python39Packages.idna
- python39Packages.intreehooks
- python39Packages.iso8601
- python39Packages.jdcal
- python39Packages.jinja2
- python39Packages.lazy-object-proxy
- python39Packages.mccabe
- python39Packages.mongoengine
- python39Packages.more-itertools
- python39Packages.multidict
- python39Packages.nose
- python39Packages.openpyxl
- python39Packages.pep517
- python39Packages.pkgconfig
- python39Packages.pluggy
- python39Packages.pyasn1-modules
- python39Packages.pydocstyle
- python39Packages.pylama
- python39Packages.pytest-asyncio
- python39Packages.pytestcov (python39Packages.pytest-cov)
- python39Packages.pytest-flake8
- python39Packages.pytest-forked
- python39Packages.pytest-freezegun
- python39Packages.pytest-mock
- python39Packages.pytestrunner (python39Packages.pytest-runner)
- python39Packages.pytest-subtests
- python39Packages.pytoml
- python39Packages.simplejson
- python39Packages.sqlparse
- python39Packages.testpath
- python39Packages.text-unidecode
- python39Packages.tzdata
- python39Packages.xlrd
- python39Packages.yarl
- texinfo (texinfo6)
- thin-provisioning-tools
- unicode-emoji
- xxd (unixtools.xxd)
- uthash
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libSM
- xorg.libXdamage
- xorg.libXfixes
- xorg.libXi
- xorg.libXinerama
- xorg.xcbutilrenderutil
- zip

  13 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/8/clang/default.nix:49:7:
```
   |
49 |       ./purity.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/6/clang/default.nix:44:7:
```
   |
44 |       ./purity.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/10/clang/default.nix:45:7:
```
   |
45 |       ./purity.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/7/clang/default.nix:48:7:
```
   |
48 |       ./purity.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/11/clang/default.nix:45:7:
```
   |
45 |       ./purity.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/12/clang/default.nix:44:7:
```
   |
44 |       ./purity.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/5/clang/default.nix:45:7:
```
   |
45 |       ./gnu-install-dirs.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/5/clang/default.nix:46:7:
```
   |
46 |       (substituteAll {
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/6/clang/default.nix:46:7:
```
   |
46 |       (substituteAll {
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/6/clang/default.nix:45:7:
```
   |
45 |       ./gnu-install-dirs.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/5/clang/default.nix:44:7:
```
   |
44 |       ./purity.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/8/clang/default.nix:50:7:
```
   |
50 |       ./xpc.patch
   |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/9/clang/default.nix:49:7:
```
   |
49 |       ./purity.patch
   |       ^
```
--------

Result of `nixpkgs-review pr 124341` at 7e49e3ea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1529 packages marked as broken and skipped:

- SDL_sixel
- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- ...

  35760 packages skipped due to time constraints:

- AMB-plugins
- AusweisApp2
- CHOWTapeModel
- CoinMP
- DisnixWebService
- EBTKS
- EmptyEpsilon
- FIL-plugins
- Fabric (python38Packages.Fabric)
- LAStools
- ...

  298 packages built successfully:

- acl
- alegreya-sans
- alt-ergo
- amoeba-data
- arc_unpacker
- arduino-mk
- aspellDicts.la
- aspellDicts.ms
- atk (gnome.atk ,gnome2.atk)
- bash (runtimeShellPackage)
- bfetch
- bintoolsNoLibc (binutilsNoLibc)
- cairo (gnome2.cairo)
- ccloud-cli
- commonsFileUpload
- copyright-update
- curlftpfs
- dav1d
- deer
- dehydrated
- discocss
- disfetch
- docbook-xsl-ns (docbook_xsl_ns)
- docbook_sgml_dtd_41
- dwmblocks
- edusong
- enableGCOVInstrumentation
- epoxy
- fet-sh
- fontconfig
- fontforge (fontforge-fonttools ,python38Packages.fontforge)
- fpp
- gd
- gdk-pixbuf
- gi-docgen
- gobject-introspection (gnome.gobject-introspection)
- gsettings-desktop-schemas (gnome.gsettings-desktop-schemas)
- pango (gnome2.pango)
- gnomeExtensions.archlinux-updates-indicator
- gnomeExtensions.better-osd-gnome-40
- gnomeExtensions.colortint
- gnomeExtensions.colosseum
- gnomeExtensions.draw-on-your-screen
- gnomeExtensions.espresso
- gnomeExtensions.jiggle
- gnomeExtensions.kimpanel
- gnomeExtensions.lunar-calendar
- gnomeExtensions.mpris-indicator-button
- gnomeExtensions.nasa-apod
- gnomeExtensions.panel-scroll
- gnomeExtensions.right-click-down
- gnomeExtensions.sermon
- gnomeExtensions.worksets
- gnomeExtensions.workspace-switch-wraparound
- gnu-config
- python3 (gnuradioPackages.python ,python38 ,python38Packages.python ,sourcehut.python)
- gwtdragdrop
- hacpack
- harfbuzz
- llvmPackages_9.stdenv (haskellPackages.llvmPackages.stdenv)
- hunspellDicts.it-it (hunspellDicts.it_IT)
- installShellFiles
- iodash
- ipcalc
- isocodes
- jpylyzer (python38Packages.jpylyzer)
- json-glib
- kakounePlugins.connect-kak
- kakounePlugins.kakoune-rainbow
- keepBuildTree
- kexectools
- l2md
- lcms2
- libGL
- libbtbb
- libdevil-nox
- libdrm
- libgcrypt
- libglvnd
- libimagequant
- libjpeg (libjpeg_turbo)
- libksba
- libmicrohttpd (libmicrohttpd_0_9_71)
- libmng
- libqrtr-glib
- libtiff
- libvdpau
- libwebp
- libxml2Python
- linuxHeaders
- linuxPackages_4_9.isgx
- linuxPackages_5_11.rtw88 (linuxPackages_5_11.rtlwifi_new ,linuxPackages_latest.rtlwifi_new ,linuxPackages_latest.rtw88)
- linuxPackages_5_12.isgx
- linuxPackages_lqx.vendor-reset
- llvmPackages_11.libcxx (llvmPackages_latest.libcxx)
- llvmPackages_11.libcxxStdenv (llvmPackages_latest.libcxxStdenv)
- llvmPackages_11.stdenv (llvmPackages_latest.stdenv)
- llvmPackages_5.libcxxabi
- llvmPackages_5.stdenv
- llvmPackages_6.libcxxStdenv
- lsb-release
- lz4
- mobile-broadband-provider-info
- monoDLLFixer
- mpvScripts.simple-mpv-webui
- multipart-parser-c
- nix-zsh-completions
- npth
- passExtensions.pass-genphrase
- perl532Packages.EncodeLocale
- perl532Packages.FCGIProcManager
- perl532Packages.FontTTF
- perl532Packages.TimeDate
- pikchr
- pixman (xorg.pixman)
- polytopes_db
- profont
- python38Packages.Babel
- python38Packages.Mako
- python38Packages.apipkg
- python38Packages.astor
- python38Packages.async_generator
- python38Packages.backcall
- python38Packages.backports-entry-points-selectable
- python38Packages.blinker
- python38Packages.brotli
- python38Packages.certifi
- python38Packages.click
- python38Packages.cloudpickle
- python38Packages.dateutil (python38Packages.python-dateutil)
- python38Packages.deprecation
- python38Packages.django (python38Packages.django_2)
- python38Packages.entrypoints
- python38Packages.et_xmlfile
- python38Packages.execnet
- python38Packages.flake8
- python38Packages.flaky
- python38Packages.flit-core
- python38Packages.freezegun
- python38Packages.gunicorn
- python38Packages.hyperlink
- python38Packages.idna
- python38Packages.imagesize
- python38Packages.intreehooks
- python38Packages.ipython_genutils
- python38Packages.iso8601
- python38Packages.jdcal
- python38Packages.jinja2
- python38Packages.libevdev
- python38Packages.libxml2
- python38Packages.mccabe
- python38Packages.multidict
- python38Packages.munkres
- python38Packages.nose
- python38Packages.packaging
- python38Packages.pep517
- python38Packages.pexpect
- python38Packages.pip
- python38Packages.pipBuildHook
- python38Packages.pretend
- python38Packages.py-cpuinfo
- python38Packages.pyasn1-modules
- python38Packages.pycairo
- python38Packages.pydocstyle
- python38Packages.pygobject3
- python38Packages.pyhamcrest
- python38Packages.pylama
- python38Packages.pytest (python38Packages.pytest_6)
- python38Packages.pytest-asyncio
- python38Packages.pytest-benchmark
- python38Packages.pytestcov (python38Packages.pytest-cov)
- python38Packages.pytest-expect
- python38Packages.pytest-flake8
- python38Packages.pytest-forked
- python38Packages.pytest-freezegun
- python38Packages.pytest-mock
- python38Packages.pytestrunner (python38Packages.pytest-runner)
- python38Packages.pytest-subtests
- python38Packages.pytest-xdist (python38Packages.pytest_xdist)
- python38Packages.pytestCheckHook
- python38Packages.pythonImportsCheckHook
- python38Packages.pytoml
- python38Packages.send2trash
- python38Packages.simplejson
- python38Packages.smartypants
- python38Packages.sortedcontainers
- python38Packages.sqlparse
- python38Packages.tappy
- python38Packages.text-unidecode
- python38Packages.typogrify
- python38Packages.u-msgpack-python
- python38Packages.ukpostcodeparser
- python38Packages.urllib3
- python38Packages.webencodings
- python38Packages.wrapPython
- python38Packages.yarl
- python39Packages.apipkg
- python39Packages.astor
- python39Packages.async_generator
- python39Packages.backports-entry-points-selectable
- python39Packages.blinker
- python39Packages.click
- python39Packages.cloudpickle
- python39Packages.entrypoints
- python39Packages.execnet
- python39Packages.flake8
- python39Packages.flaky
- python39Packages.flit-core
- python39Packages.freezegun
- python39Packages.gunicorn
- python39Packages.hyperlink
- python39Packages.idna
- python39Packages.importlib-metadata
- python39Packages.intreehooks
- python39Packages.iso8601
- python39Packages.jinja2
- python39Packages.mccabe
- python39Packages.packaging
- python39Packages.pipBuildHook
- python39Packages.pluggy
- python39Packages.psutil
- python39Packages.purl
- python39Packages.pycparser
- python39Packages.pydocstyle
- python39Packages.pylama
- python39Packages.pytest (python39Packages.pytest_6)
- python39Packages.pytest-asyncio
- python39Packages.pytestcov (python39Packages.pytest-cov)
- python39Packages.pytest-expect
- python39Packages.pytest-forked
- python39Packages.pytest-freezegun
- python39Packages.pytest-mock
- python39Packages.pytestrunner (python39Packages.pytest-runner)
- python39Packages.pytest-subtests
- python39Packages.pytestCheckHook
- python39Packages.pytoml
- python39Packages.setuptoolsBuildHook
- python39Packages.simplejson
- python39Packages.sqlparse
- python39Packages.text-unidecode
- python39Packages.typing-extensions
- python39Packages.tzdata
- python39Packages.u-msgpack-python
- python39Packages.webencodings
- rtl8723bs-firmware
- rubyPackages.i18n (rubyPackages_2_7.i18n)
- rubyPackages.minitest (rubyPackages_2_7.minitest)
- rubyPackages.red-colors (rubyPackages_2_7.red-colors)
- rubyPackages.zeitwerk (rubyPackages_2_7.zeitwerk)
- shhopt
- source-han-mono
- speedread
- subdl
- tmuxPlugins.fpp
- tmuxPlugins.nord
- tmuxPlugins.online-status
- unicode-emoji
- unixtools.arp
- unixtools.ifconfig
- unixtools.netstat
- unixtools.nettools
- unixtools.route
- volk
- vscode-extensions.edonet.vscode-command-runner
- vscode-extensions.gruntfuggly.todo-tree
- vscode-extensions.justusadam.language-haskell
- vscode-extensions.timonwong.shellcheck
- vscode-extensions.zhuangtongfa.material-theme
- woof
- xfce.automakeAddFlags
- xidel
- xkeyboard_config (xorg.xkeyboardconfig)
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libX11
- xorg.libXScrnSaver
- xorg.libXcomposite
- xorg.libXcursor
- xorg.libXdamage
- xorg.libXext
- xorg.libXfixes
- xorg.libXft
- xorg.libXi
- xorg.libXinerama
- xorg.libXrandr
- xorg.libXrender
- xorg.libXt
- xorg.libXtst
- xorg.libXv
- xorg.libXxf86vm
- xorg.xcbutilimage
- xorg.xtrans
- xsimd
- xxHash
- yafetch
- yarn
- zfsnap
- zsh-autosuggestions
- zsh-z
