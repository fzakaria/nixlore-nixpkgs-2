From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pillow: disable failing test on python2
Date: Wed, 17 Mar 2021 20:48:15 +0000
Message-ID: <116664.c801432806@nixpkgs.nixlore.dev>
In-Reply-To: <116664@nixpkgs.nixlore.dev>
References: <116664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116664#issuecomment-801432806
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116664` at 36ef2f1b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- blastem
- mailpile

  9 packages skipped due to time constraints:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- grass

  18 packages built successfully:

- cura_stable <https://gist.github.com/87e3ac7cdab7370b9708c53755775110>
- displaycal <https://gist.github.com/ff265c8be47f72ff61cf4e7179fca4fe>
- dockbarx <https://gist.github.com/270b405402d4041c6f28c5879f814b02>
- hplipWithPlugin_3_16_11 <https://gist.github.com/c4b4578308939b6b54ca1d7706dded72>
- hplipWithPlugin_3_18_5 <https://gist.github.com/40cd78de144c8766769eb719b43b58ab>
- hplip_3_16_11 <https://gist.github.com/646eb1b6cbee0e1c2ebac9a73671876c>
- hplip_3_18_5 <https://gist.github.com/a622b80fa084c190b18cfa57cf26a634>
- impressive <https://gist.github.com/99bc5f8ca9c4975398bc76c3040cb273>
- loxodo <https://gist.github.com/e22d56c00b304263e85ebe0001a4e3fa>
- metamorphose2 <https://gist.github.com/ed59b6478ead9537d1d7ac26f711f70f>
- ocropus <https://gist.github.com/8b1c94bf9196a3755c90b1449b93d32b>
- odpdown <https://gist.github.com/8f1ec48df2b6729cddea80afb2bf5d99>
- plover.stable <https://gist.github.com/074817b3a03281e3af8e55449f0df52f>
- rainbowstream <https://gist.github.com/2084b2b30e043881c3da433c21d1f75f>
- scribus <https://gist.github.com/6490d0dbba13aeeb4cc546b88572a77e>
- torchat <https://gist.github.com/7b565250c2bc3fdf740caa5fb3c4cdf2>
- winpdb <https://gist.github.com/c913f6ab4e6e7c8dee67c7ed64e7d1d7>
- xfce.xfce4-dockbarx-plugin <https://gist.github.com/e17d420b262d166584a204be186e00ad> (xfce.xfce4_dockbarx_plugin)

--------

Result of `nixpkgs-review pr 116664` at 36ef2f1b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- mailpile

  8 packages skipped due to time constraints:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds

  23 packages built successfully:

- blastem <https://gist.github.com/61d7bd3633e0753e8ac4a6768d2a4f9c>
- curaByDagoma <https://gist.github.com/f636e9a1d1a2c5072e59482d71f6f7a8>
- cura_stable <https://gist.github.com/349e5e4bb6d7a77f536b77cc28fe7683>
- displaycal <https://gist.github.com/eace871a9746e0f5ae2a4cb5817e6e9d>
- dockbarx <https://gist.github.com/53a907700f177715efa2adb936723e94>
- grass <https://gist.github.com/d93da85ea8ac8668d7f81b7113b24eb0>
- hplipWithPlugin_3_16_11 <https://gist.github.com/d6fb99db95b81bd27556e28380129071>
- hplipWithPlugin_3_18_5 <https://gist.github.com/851ce562cc731c8f95f805b90b801d7f>
- hplip_3_16_11 <https://gist.github.com/ffa3bae0a276adb5a335ce9c323e2de9>
- hplip_3_18_5 <https://gist.github.com/0c2269618c5fc394e44938a421b06ef9>
- impressive <https://gist.github.com/6341c498ab8113b20ee631ddf1b0928b>
- loxodo <https://gist.github.com/f19f1ba7d0f261dcbe92734ce3371239>
- metamorphose2 <https://gist.github.com/d8932d041a4771e4cab3404824aa9079>
- ocropus <https://gist.github.com/4cda47d68f4e0c159ad3b51e038f4f9e>
- odpdown <https://gist.github.com/b90b22d973b28994101c08fb5c832e87>
- pdfread <https://gist.github.com/faf9dfd7d6119322dda92e3ebd82b378>
- plover.stable <https://gist.github.com/d07e2829dd10645b54e08e1cb1396182>
- rainbowstream <https://gist.github.com/2e4b1f1081f5953a2a174103faaf9e49>
- scribus <https://gist.github.com/65be5610caf2589a50433c43dc6683fa>
- scyther <https://gist.github.com/4bc8870b241b9ca2ad20d9ee0ca59b0f>
- torchat <https://gist.github.com/80be9cc09fdbb67f9e95f62dc0cd5e1f>
- winpdb <https://gist.github.com/8784721d209063b827687cefada1c3d5>
- xfce.xfce4-dockbarx-plugin <https://gist.github.com/f0a6aaf9ad6e52123d15e8fd64a2c9b7> (xfce.xfce4_dockbarx_plugin)
