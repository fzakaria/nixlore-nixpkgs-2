From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.4.8 -> 1.4.9
Date: Mon, 15 Mar 2021 23:49:32 +0000
Message-ID: <115625.c799836882@nixpkgs.nixlore.dev>
In-Reply-To: <115625@nixpkgs.nixlore.dev>
References: <115625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115625#issuecomment-799836882
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115625` at 8a70fe08 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1201 packages marked as broken and skipped:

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

  22063 packages skipped due to time constraints:

- AusweisApp2
- EBTKS
- EmptyEpsilon
- Fabric
- LAStools
- LASzip
- LASzip2
- Literate
- MIDIVisualizer
- MMA
- ...

  50 packages built successfully:

- brotli <https://gist.github.com/4a38e67944325cdb99b08a6e4e5702e9>
- cmake <https://gist.github.com/2a44ae1f5076d626a100e22f8fe22923>
- cryptsetup <https://gist.github.com/053ca12fd8b04370d8067444ba726c63>
- curl <https://gist.github.com/9b5a1c292390a44f81724d4c9fdf7e6d>
- eigen <https://gist.github.com/59437fe5948aa583dac4d6552a24234b>
- fontconfig <https://gist.github.com/09db1b29fde648a3d8caba5f7c8cc7cd>
- gd <https://gist.github.com/ecf058b370607209724c6d773e8d14ab>
- gdb <https://gist.github.com/5e1af3ebd5c3ffe36f2cb560222e2435>
- glib <https://gist.github.com/471238a301e6a512ba1a3b733f6916da> (gnome2.glib ,gnome3.glib)
- gtk-doc <https://gist.github.com/be9dcd873c3b26cf4630c1dcb1cc0d43> (gnome2.gtkdoc)
- graphite2 <https://gist.github.com/ab6f1e9439b525dbb0b8074a8e2a0137>
- gts <https://gist.github.com/575029352daa9a2c52996c81e101fb0f>
- hidapi <https://gist.github.com/d6bdb01e5a2e01ddc158802f5ca9d4c3>
- ilmbase <https://gist.github.com/55f96d6d32e65d188082ca479ab107da>
- json_c <https://gist.github.com/f002768557672b38f9260e23edbebba6>
- lcms2 <https://gist.github.com/3ba977233f4fb83898cafae0d912e8c3>
- libarchive <https://gist.github.com/e90952d7af00cc7a87eb31d79839d38c>
- libcbor <https://gist.github.com/02a894a8236392249c86d69f065a9c28>
- libdevil-nox <https://gist.github.com/c4ec2db4ca6a41fac0fcc48ad131a82d>
- libfido2 <https://gist.github.com/c863073de9dca61894dfa479d55828a6>
- libipt <https://gist.github.com/31e5081c8f4ca2d0e46073ec925c20b4>
- libjpeg <https://gist.github.com/344ba01535a92133c6ef27c9a2c673c6> (libjpeg_turbo)
- libmicrohttpd <https://gist.github.com/13a74cf4c9994c73c44e3553affda4bb> (libmicrohttpd_0_9_71)
- libmng <https://gist.github.com/b675fc622fdf941482550f2c56cb6e2e>
- libstemmer <https://gist.github.com/dc963b4afdacec3929450eae8525afcd>
- libtiff <https://gist.github.com/3d50f44364f03f8f0d4c07fa9eb9c2f2>
- libusb1 <https://gist.github.com/0348937e480eebac71b5cb0bd1a7b9e2>
- libwebp <https://gist.github.com/61504fba01cb8209b170738978f5fe0c>
- lvm2 <https://gist.github.com/dde1bfde3c8f52582b8fb7187669fec3>
- nlohmann_json <https://gist.github.com/6850c4c189e2040df0e45ee7e10d7ebc>
- openexr <https://gist.github.com/c46886c1f23d546f4b0f7a91d7721623>
- openssh <https://gist.github.com/ef129617461cada87c29730b976afe65>
- poppler_data <https://gist.github.com/71ff5da84200c62de9b24038dc2a1b47>
- python38Packages.PyStemmer <https://gist.github.com/8533e2101fa6a38ec84405d020234efa>
- python38Packages.cython <https://gist.github.com/887b9e7476b9de4faeeb9c3dccedf144>
- python38Packages.fontforge <https://gist.github.com/bfbd1f90c05c5b5095d0d04dfdf727d9>
- python38Packages.lxml <https://gist.github.com/a87bcc9568767c1de79ce74214ebe19c>
- python38Packages.pydocstyle <https://gist.github.com/654adb031b49a5ce9272a0581ac442ea>
- python38Packages.pylama <https://gist.github.com/fab604fc557e60c457264c587e1603ed>
- python38Packages.pyyaml <https://gist.github.com/8704f6df461a1b58c73cabb6f49bc0f0>
- python38Packages.snowballstemmer <https://gist.github.com/b455250e4da78fd3c87f6623be28132c>
- shared-mime-info <https://gist.github.com/977482328e583967323f3da41c3fbedb>
- soxr <https://gist.github.com/6d8cdc1735b68589f4adb8d4dc096a31>
- systemdMinimal <https://gist.github.com/696346935f1375888f97f72c7e4e745c>
- vulkan-headers <https://gist.github.com/9ffdb51ef969b9a199b574979adc3d66>
- woff2 <https://gist.github.com/82a0bbe96185388ef891aab2c0abd6a7>
- xlibsWrapper <https://gist.github.com/56994187fc6dccc6944d7ef99cdb1fa7> (xorg.xlibsWrapper)
- xorg.libXft <https://gist.github.com/0b02dbce172886f3aa64c8d84d3c1747>
- zeromq <https://gist.github.com/7be1d966077855133f4a8d66cdb93264> (zeromq4)
- zstd <https://gist.github.com/0b7cfac0bec58bbb30aa586c54b911d9>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/compression/zstd/default.nix:24:5:
```
   |
24 |     ./playtests-darwin.patch
   |     ^
```
