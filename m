From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygments: 2.7.4 -> 2.8.1
Date: Thu, 18 Mar 2021 09:37:50 +0000
Message-ID: <116710.c801774854@nixpkgs.nixlore.dev>
In-Reply-To: <116710@nixpkgs.nixlore.dev>
References: <116710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116710#issuecomment-801774854
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116710` at ca8f9a24 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  745 packages marked as broken and skipped:

- adobe-reader
- agdaPackages.iowa-stdlib
- aldor
- aliceml
- alliance
- amule
- amuleDaemon
- amuleGui
- aqemu
- atom-beta
- ...

  20817 packages skipped due to time constraints:

- AusweisApp2
- EBTKS
- EmptyEpsilon
- Fabric
- Literate
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- OVMF-CSM
- ...

  80 packages built successfully:

- asciidoctor <https://gist.github.com/da1f91d56aa8228c4207ced89fd98d04>
- atk <https://gist.github.com/9ec3770f5f875ab4762faf07446155dd> (gnome2.atk ,gnome3.atk)
- cairo <https://gist.github.com/ff0cab799953decb57c6201ffaebf504> (gnome2.cairo)
- epoxy <https://gist.github.com/b3e5b39dc8f6b04de6de71c1998e1562>
- fontconfig <https://gist.github.com/d198a35aea7d39e02cd2b50aa306895c>
- gd <https://gist.github.com/06e9de306985f25b14e16538a07104f6>
- gdk-pixbuf <https://gist.github.com/31627957f7efb3f6d0a683c897199684>
- glib <https://gist.github.com/06246e01c5107a1528b7e17ed60c3eb2> (gnome2.glib ,gnome3.glib)
- gtk-doc <https://gist.github.com/761029602c3e2af3efaba4b92f941d76> (gnome2.gtkdoc)
- gobject-introspection <https://gist.github.com/df8bc4b7bfe999a24f2f5605b84dbbdc> (gnome3.gobject-introspection)
- gsettings-desktop-schemas <https://gist.github.com/f516aff02009fd51389f68e49d2b306c> (gnome3.gsettings-desktop-schemas)
- gts <https://gist.github.com/fc284abb251b849094f423e5aeac26a5>
- harfbuzz <https://gist.github.com/c7ee96bb0497225207557df88404dad0>
- json-glib <https://gist.github.com/5f8f193360498008e062de77d60fc461>
- libGL
- libqrtr-glib <https://gist.github.com/1dec987045bec974401bf0512c141109>
- libva <https://gist.github.com/0ed6ffcf4180478181b1a443cd009435>
- libva-minimal <https://gist.github.com/d815fadef66b5a531195ef7b66ab1025>
- mesa <https://gist.github.com/c0e38cf1e03d744d164ff9d364651a0d>
- pango <https://gist.github.com/a6f336f9da730605c4a60bd29f490543>
- python38Packages.Babel <https://gist.github.com/45194f2e8befafb233409771b21c9d94>
- python38Packages.Mako <https://gist.github.com/f70c4c1466402f1576aa0d108001c52b>
- python38Packages.alabaster <https://gist.github.com/ee91663e0c40a266df7910ac329dd4dc>
- python38Packages.apipkg <https://gist.github.com/f19c8c5f96968470f8c6395349475e8e>
- python38Packages.astor <https://gist.github.com/8bc69ff9c133f2d6946e7e1302105a6d>
- python38Packages.async_generator <https://gist.github.com/63f0175142d0f8f7f6afbdb277891b18>
- python38Packages.backcall <https://gist.github.com/39717e3014de8aaf91fdf7db08ea966b>
- python38Packages.blinker <https://gist.github.com/4de36a1a54ede5fc9b315c89758e3860>
- python38Packages.brotli <https://gist.github.com/c3c1bf8d45b538d34a723c70b44005b4>
- python38Packages.click <https://gist.github.com/71de8f516ab5c05fa698237a93fe14c1>
- python38Packages.entrypoints <https://gist.github.com/80ee192fa24268fd6ffe8fd2cea0ca4b>
- python38Packages.execnet <https://gist.github.com/e4c8cc5ec9bf7dd58b72e180dc9b51c0>
- python38Packages.flake8 <https://gist.github.com/95b882cc7a68b9eaf4a3cd252744e4ad>
- python38Packages.flaky <https://gist.github.com/15776ad4910ad640e2047fc2bef93f2d>
- python38Packages.fontforge <https://gist.github.com/cad78dd970dc2cb636c695c10399ad4a>
- python38Packages.freezegun <https://gist.github.com/9b653be532c876bbac2ef93a658b1821>
- python38Packages.gunicorn <https://gist.github.com/174a3fd2a6d50beb5b3b9adef678e6d8>
- python38Packages.html5lib <https://gist.github.com/9ae61be7824fe5def2d832e1c51593ca>
- python38Packages.intreehooks <https://gist.github.com/b37b791c8ec702291ca5e7280b9eb76a>
- python38Packages.iso8601 <https://gist.github.com/5027b7ba95c0815291d1922958bfee1a>
- python38Packages.jdcal <https://gist.github.com/768c940221c8a4b26ccca5f5a58213ce>
- python38Packages.jinja2 <https://gist.github.com/2beedea1075d081d2d7f18c4e738917f>
- python38Packages.jupyterlab-pygments <https://gist.github.com/4b93d2e7d8a34cd2c01301f13675a8d2>
- python38Packages.libevdev <https://gist.github.com/1649cc50608678c89b9d8e2f9f862eb2>
- python38Packages.mccabe <https://gist.github.com/a597f0ef069228cc56472bd391d8c0fe>
- python38Packages.munkres <https://gist.github.com/19eba5abdec983825194a24dba597d2b>
- python38Packages.pastel <https://gist.github.com/7cb0c04b7f160344cd27bb5a52038573>
- python38Packages.pep517 <https://gist.github.com/1a327df0ea9828855d0ae551e5a3a162>
- python38Packages.psutil <https://gist.github.com/8ad474c9ff43024045f7984f5995bde5>
- python38Packages.pyasn1-modules <https://gist.github.com/6661418e8dfcc836290323fee46b6693>
- python38Packages.pycairo <https://gist.github.com/e27a228a2b33475508b90bc74a2e5681>
- python38Packages.pydocstyle <https://gist.github.com/06a8dd89384a1e56d25e5adf06480626>
- python38Packages.pygments <https://gist.github.com/0b51d4c2704170fc121160775b085de9>
- python38Packages.pygobject3 <https://gist.github.com/b066b80664d8b00f9c8043db93ef1b81>
- python38Packages.pylama <https://gist.github.com/78b2d0601f3e191a60dbf64c2eb92c36>
- python38Packages.pytest <https://gist.github.com/017aa6c997a7cfa284ffd693f94ad088> (python38Packages.pytest_6)
- python38Packages.pytest-asyncio <https://gist.github.com/0aae6caf620374c008a35158e91b09ff>
- python38Packages.pytestcov <https://gist.github.com/2876940d3d63730ea7a586913227ee62> (python38Packages.pytest-cov)
- python38Packages.pytest-expect <https://gist.github.com/6d39fbe15c11f6a54cf514e094958107>
- python38Packages.pytest-flake8 <https://gist.github.com/6c1fb12d75f9ef6ac2895fe7f537f8cf>
- python38Packages.pytest-forked <https://gist.github.com/dc15a35ac03a39136171b9bc63224e0b>
- python38Packages.pytest-freezegun <https://gist.github.com/36ca701691f90c35aa28bf504794b5e1>
- python38Packages.pytest-mock <https://gist.github.com/e1e4c361669f0d51463687146a1d1f6b>
- python38Packages.pytestrunner <https://gist.github.com/91d19195c2604e805733a4304aeb366d> (python38Packages.pytest-runner)
- python38Packages.pytest-subtests <https://gist.github.com/bb5f02372a2607d1a0ede65ba37fc9bf>
- python38Packages.pytest-xdist <https://gist.github.com/e5b95c10473c7b3a30c68e50a65b5623> (python38Packages.pytest_xdist)
- python38Packages.pytestCheckHook
- python38Packages.pytoml <https://gist.github.com/8fcf678aa78c4bf0b95eebceace17dce>
- python38Packages.send2trash <https://gist.github.com/8f1de14f1a0469126096e7a0c2cab16e>
- python38Packages.simplejson <https://gist.github.com/9e9bcedf91da67f9c6ed6f65bb99ff6c>
- python38Packages.sqlparse <https://gist.github.com/faf7fadd82038e24de40b49439532c01>
- python38Packages.text-unidecode <https://gist.github.com/e2d32f4e7a8d64218ab64eb00a418b66>
- python38Packages.webencodings <https://gist.github.com/870ee2b54ac65e8fae1d01c00b935a71>
- python38Packages.whoosh <https://gist.github.com/7f48e76d39f014e3bf644269c812c13c>
- shared-mime-info <https://gist.github.com/cd841649e0b06795f6068b23d7318992>
- volk <https://gist.github.com/f4fb2ae66c49f26a1dc7268d1cd5128d>
- wayland <https://gist.github.com/fd665d668899d2ef0fd0b8524841b529>
- wayland-protocols <https://gist.github.com/b95ff7f73cafb1fa1768b04942d31bea>
- xlibsWrapper <https://gist.github.com/c4161560345b360243886aba618c75af> (xorg.xlibsWrapper)
- xorg.libXft <https://gist.github.com/2f9f82475cee7497629d1342a0a75207>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/Pygments/default.nix:25:5:
```
   |
25 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
