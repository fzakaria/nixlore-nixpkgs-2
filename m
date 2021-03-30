From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] python3Packages.pillow: add patches for multiple vulnerabilities
Date: Tue, 30 Mar 2021 21:49:19 +0000
Message-ID: <118097.c810600329@nixpkgs.nixlore.dev>
In-Reply-To: <118097@nixpkgs.nixlore.dev>
References: <118097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118097#issuecomment-810600329
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118097` at e4d3b272 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  144 packages marked as broken and skipped:

- aldor
- anki
- ankisyncd
- avian
- cassandra_2_1
- cassandra_2_2
- cq-editor
- deeptools
- foo-yc20
- haskellPackages.sbv
- ...

  579 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alchemy
- alda
- alloy (alloy5)
- alloy4
- ammonite (ammonite_2_13)
- ...

  241 packages built successfully:

- actdiag (python38Packages.actdiag)
- almonds
- aws-google-auth
- blockdiag (python38Packages.blockdiag)
- buku
- colorz
- dvc
- dvc-with-remotes
- fdroidserver
- flashfocus
- fop
- gajim
- gif-for-cli
- legit (gitAndTools.legit)
- gitless
- hocr-tools (python38Packages.hocr-tools)
- hwi (python38Packages.hwi)
- hy
- image-analyzer
- img2pdf (python38Packages.img2pdf)
- imgp
- jellyfin-mpv-shim
- jre (jre8 ,jre8_headless ,jre_headless)
- ledger_agent (python38Packages.ledger_agent)
- lollypop
- mautrix-telegram
- mirage-im
- noteshrink
- nwdiag (python38Packages.nwdiag)
- paperwork
- pdfarranger
- pitivi
- psrecord
- pysolfc
- python37Packages.Keras
- python37Packages.Pweave
- python37Packages.aafigure
- python37Packages.actdiag
- python37Packages.androguard
- python37Packages.aria2p
- python37Packages.asciimatics
- python37Packages.ase
- python37Packages.bayespy
- python37Packages.blockdiag
- python37Packages.blockdiagcontrib-cisco
- python37Packages.bokeh
- python37Packages.booleanoperations
- python37Packages.cairosvg
- python37Packages.clint
- python37Packages.colorcet
- python37Packages.dask
- python37Packages.datadog
- python37Packages.deap
- python37Packages.defcon
- python37Packages.descartes
- python37Packages.django-raster
- python37Packages.django-simple-captcha
- python37Packages.django-versatileimagefield
- python37Packages.django_silk
- python37Packages.dufte
- python37Packages.easy-thumbnails
- python37Packages.face_recognition
- python37Packages.fontmath
- python37Packages.fontparts
- python37Packages.fontpens
- python37Packages.fonttools
- python37Packages.gplaycli
- python37Packages.handout
- python37Packages.hocr-tools
- python37Packages.holoviews
- python37Packages.hvplot
- python37Packages.hwi
- python37Packages.imageio
- python37Packages.ipympl
- python37Packages.keepkey
- python37Packages.keras-preprocessing
- python37Packages.ledger_agent
- python37Packages.ledgerblue
- python37Packages.lightning
- python37Packages.livelossplot
- python37Packages.matplotlib
- python37Packages.memory_profiler
- python37Packages.moderngl-window
- python37Packages.moviepy
- python37Packages.mutatormath
- python37Packages.nbsmoke
- python37Packages.nbval
- python37Packages.nose_progressive
- python37Packages.nwdiag
- python37Packages.osmpythontools
- python37Packages.panel
- python37Packages.paperwork-backend
- python37Packages.pdf2image
- python37Packages.phik
- python37Packages.pilkit
- python37Packages.pillow
- python37Packages.pillowfight
- python37Packages.plexapi
- python37Packages.privacyidea
- python37Packages.pyalgotrade
- python37Packages.pyavm
- python37Packages.pydenticon
- python37Packages.pymatgen
- python37Packages.pymatgen-lammps
- python37Packages.pyocr
- python37Packages.pyopengl
- python37Packages.pyphotonfile
- python37Packages.pypillowfight
- python37Packages.pyscreenshot
- python37Packages.pyssim
- python37Packages.pystray
- python37Packages.pytesseract
- python37Packages.pytest-mpl
- python37Packages.qrcode
- python37Packages.rainbowstream
- python37Packages.regional
- python37Packages.reportlab
- python37Packages.runway-python
- python37Packages.scapy
- python37Packages.seaborn
- python37Packages.seqdiag
- python37Packages.showit
- python37Packages.sphinxcontrib-blockdiag
- python37Packages.spyder-kernels_0_5
- python37Packages.svglib
- python37Packages.tadasets
- python37Packages.trezor
- python37Packages.trezor_agent
- python37Packages.ueberzug
- python37Packages.ufoprocessor
- python37Packages.vidstab
- python37Packages.weasyprint
- python37Packages.willow
- python37Packages.wordcloud
- python37Packages.xhtml2pdf
- python37Packages.xpybutil
- python38Packages.Keras
- python38Packages.Pweave
- python38Packages.aafigure
- python38Packages.androguard
- python38Packages.aria2p
- python38Packages.asciimatics
- python38Packages.ase
- python38Packages.basemap
- python38Packages.bayespy
- python38Packages.blockdiagcontrib-cisco
- python38Packages.bokeh
- python38Packages.booleanoperations
- python38Packages.cairosvg
- python38Packages.clint
- python38Packages.colorcet
- python38Packages.datadog
- python38Packages.deap
- python38Packages.defcon
- python38Packages.descartes
- python38Packages.django-raster
- python38Packages.django-simple-captcha
- python38Packages.django-versatileimagefield
- python38Packages.dufte
- python38Packages.easy-thumbnails
- python38Packages.face_recognition
- python38Packages.flask-admin
- python38Packages.fontmath
- python38Packages.fontparts
- python38Packages.fontpens
- python38Packages.fonttools
- python38Packages.gplaycli
- python38Packages.handout
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.imageio
- python38Packages.ipympl
- python38Packages.keepkey
- python38Packages.keras-preprocessing
- python38Packages.ledgerblue
- python38Packages.lightning
- python38Packages.matplotlib
- python38Packages.memory_profiler
- python38Packages.moderngl-window
- python38Packages.moviepy
- python38Packages.mutatormath
- python38Packages.nbsmoke
- python38Packages.nbval
- python38Packages.nose_progressive
- python38Packages.osmpythontools
- python38Packages.panel
- python38Packages.paperwork-backend
- python38Packages.pdf2image
- python38Packages.phik
- python38Packages.pikepdf
- python38Packages.pilkit
- python38Packages.pillow
- python38Packages.pillowfight
- python38Packages.pint
- python38Packages.plexapi
- python38Packages.privacyidea
- python38Packages.pyalgotrade
- python38Packages.pyavm
- python38Packages.pydenticon
- python38Packages.pymatgen
- python38Packages.pymatgen-lammps
- python38Packages.pyocr
- python38Packages.pyopengl
- python38Packages.pyphotonfile
- python38Packages.pypillowfight
- python38Packages.pyscreenshot
- python38Packages.pyssim
- python38Packages.pystray
- python38Packages.pytesseract
- python38Packages.pytest-mpl
- python38Packages.qrcode
- python38Packages.rainbowstream
- python38Packages.regional
- python38Packages.reportlab
- python38Packages.runway-python
- python38Packages.scapy
- python38Packages.seaborn
- seqdiag (python38Packages.seqdiag)
- python38Packages.showit
- python38Packages.sphinxcontrib-blockdiag
- python38Packages.spyder-kernels_0_5
- python38Packages.svglib
- python38Packages.tadasets
- python38Packages.trezor
- trezor_agent (python38Packages.trezor_agent)
- ueberzug (python38Packages.ueberzug)
- python38Packages.ufoprocessor
- python38Packages.vidstab
- python38Packages.weasyprint
- python38Packages.willow
- python38Packages.wordcloud
- python38Packages.xhtml2pdf
- python38Packages.xpybutil
- ranger
- sigal
- sourcehut.metasrht
- streamlit
- variety
- vcsi
- video2midi
- wpgtk

  15 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:68:5:
```
   |
68 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:47:5:
```
   |
47 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:53:5:
```
   |
53 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:22:5:
```
   |
22 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:42:5:
```
   |
42 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:52:5:
```
   |
52 |     ./7.2.0-CVE-2021-25289.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:74:5:
```
   |
74 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:79:5:
```
   |
79 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:63:5:
```
   |
63 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:58:5:
```
   |
58 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:27:5:
```
   |
27 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:84:5:
```
   |
84 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:21:5:
```
   |
21 |     ./7.2.0-CVE-2020-35653.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:37:5:
```
   |
37 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pillow/default.nix:32:5:
```
   |
32 |     (fetchpatch {
   |     ^
```
