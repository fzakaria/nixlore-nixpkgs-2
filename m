From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick6: 6.9.12.8 -> 6.9.12-12
Date: Sun, 16 May 2021 13:18:04 +0000
Message-ID: <123227.c841816051@nixpkgs.nixlore.dev>
In-Reply-To: <123227@nixpkgs.nixlore.dev>
References: <123227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123227#issuecomment-841816051
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123227` at f1d61e1b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- cataract
- cataract-unstable
- fmbt
- imagemagick6
- imagemagick6Big
- imagemagick6_light
- pfstools
- rss-glx

  10 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/salpyjxcx7r8f0pv8rkgsnplkzbfmxdb-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/cs3arinqag7y29422bs3cv2fc2z6gyd6-imagemagick-6.9.12-12-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/salpyjxcx7r8f0pv8rkgsnplkzbfmxdb-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/cs3arinqag7y29422bs3cv2fc2z6gyd6-imagemagick-6.9.12-12-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/salpyjxcx7r8f0pv8rkgsnplkzbfmxdb-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/cs3arinqag7y29422bs3cv2fc2z6gyd6-imagemagick-6.9.12-12-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/salpyjxcx7r8f0pv8rkgsnplkzbfmxdb-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/cs3arinqag7y29422bs3cv2fc2z6gyd6-imagemagick-6.9.12-12-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/salpyjxcx7r8f0pv8rkgsnplkzbfmxdb-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/cs3arinqag7y29422bs3cv2fc2z6gyd6-imagemagick-6.9.12-12-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/salpyjxcx7r8f0pv8rkgsnplkzbfmxdb-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/cs3arinqag7y29422bs3cv2fc2z6gyd6-imagemagick-6.9.12-12-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/salpyjxcx7r8f0pv8rkgsnplkzbfmxdb-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/cs3arinqag7y29422bs3cv2fc2z6gyd6-imagemagick-6.9.12-12-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/salpyjxcx7r8f0pv8rkgsnplkzbfmxdb-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/cs3arinqag7y29422bs3cv2fc2z6gyd6-imagemagick-6.9.12-12-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/salpyjxcx7r8f0pv8rkgsnplkzbfmxdb-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/cs3arinqag7y29422bs3cv2fc2z6gyd6-imagemagick-6.9.12-12-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/salpyjxcx7r8f0pv8rkgsnplkzbfmxdb-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/cs3arinqag7y29422bs3cv2fc2z6gyd6-imagemagick-6.9.12-12-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
--------

Result of `nixpkgs-review pr 123227` at f1d61e1b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- cataract
- cataract-unstable
- fmbt
- imagemagick6
- imagemagick6Big
- imagemagick6_light
- pfstools
- rss-glx

  30 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/hirk7y9mycfvd9120jc53z7z1srlilyv-imagemagick-6.9.12-12-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/7avkbcdzn5207pld8rxnyhh473p3qn8c-imagemagick-6.9.12-12-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/hirk7y9mycfvd9120jc53z7z1srlilyv-imagemagick-6.9.12-12-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/9zpk8i1mc8yq96c67xgwrpvdmdwdzi5n-imagemagick-6.9.12-12-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/hirk7y9mycfvd9120jc53z7z1srlilyv-imagemagick-6.9.12-12-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/9zpk8i1mc8yq96c67xgwrpvdmdwdzi5n-imagemagick-6.9.12-12-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/hirk7y9mycfvd9120jc53z7z1srlilyv-imagemagick-6.9.12-12-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/9zpk8i1mc8yq96c67xgwrpvdmdwdzi5n-imagemagick-6.9.12-12-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/hirk7y9mycfvd9120jc53z7z1srlilyv-imagemagick-6.9.12-12-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/7avkbcdzn5207pld8rxnyhh473p3qn8c-imagemagick-6.9.12-12-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/7avkbcdzn5207pld8rxnyhh473p3qn8c-imagemagick-6.9.12-12-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/hirk7y9mycfvd9120jc53z7z1srlilyv-imagemagick-6.9.12-12-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/hirk7y9mycfvd9120jc53z7z1srlilyv-imagemagick-6.9.12-12-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/7avkbcdzn5207pld8rxnyhh473p3qn8c-imagemagick-6.9.12-12-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/9zpk8i1mc8yq96c67xgwrpvdmdwdzi5n-imagemagick-6.9.12-12-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/9zpk8i1mc8yq96c67xgwrpvdmdwdzi5n-imagemagick-6.9.12-12-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/9zpk8i1mc8yq96c67xgwrpvdmdwdzi5n-imagemagick-6.9.12-12-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/7avkbcdzn5207pld8rxnyhh473p3qn8c-imagemagick-6.9.12-12-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/7avkbcdzn5207pld8rxnyhh473p3qn8c-imagemagick-6.9.12-12-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/7avkbcdzn5207pld8rxnyhh473p3qn8c-imagemagick-6.9.12-12-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/hirk7y9mycfvd9120jc53z7z1srlilyv-imagemagick-6.9.12-12-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/9zpk8i1mc8yq96c67xgwrpvdmdwdzi5n-imagemagick-6.9.12-12-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/7avkbcdzn5207pld8rxnyhh473p3qn8c-imagemagick-6.9.12-12-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/hirk7y9mycfvd9120jc53z7z1srlilyv-imagemagick-6.9.12-12-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/9zpk8i1mc8yq96c67xgwrpvdmdwdzi5n-imagemagick-6.9.12-12-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/7avkbcdzn5207pld8rxnyhh473p3qn8c-imagemagick-6.9.12-12-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/7avkbcdzn5207pld8rxnyhh473p3qn8c-imagemagick-6.9.12-12-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/9zpk8i1mc8yq96c67xgwrpvdmdwdzi5n-imagemagick-6.9.12-12-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/9zpk8i1mc8yq96c67xgwrpvdmdwdzi5n-imagemagick-6.9.12-12-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b190l00n2lc6f1hbb2ibdr1gqwmxj104-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/hirk7y9mycfvd9120jc53z7z1srlilyv-imagemagick-6.9.12-12-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
