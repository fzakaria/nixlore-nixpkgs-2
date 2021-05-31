From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick6: 6.9.12-12 -> 6.9.12-14
Date: Mon, 31 May 2021 20:05:10 +0000
Message-ID: <125120.c851665196@nixpkgs.nixlore.dev>
In-Reply-To: <125120@nixpkgs.nixlore.dev>
References: <125120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125120#issuecomment-851665196
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125120` at f918478f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/sbjyv2xcip1dqh72dm5vvkzs3miia4si-imagemagick-6.9.12-14-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/sbjyv2xcip1dqh72dm5vvkzs3miia4si-imagemagick-6.9.12-14-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/65rw5chwacbxlaxixf9bswliwbv8d26q-imagemagick-6.9.12-14-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/65rw5chwacbxlaxixf9bswliwbv8d26q-imagemagick-6.9.12-14-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/sbjyv2xcip1dqh72dm5vvkzs3miia4si-imagemagick-6.9.12-14-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/idd76d802w9mndx6lqsfhdsy315cv1dr-imagemagick-6.9.12-14-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/sbjyv2xcip1dqh72dm5vvkzs3miia4si-imagemagick-6.9.12-14-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/65rw5chwacbxlaxixf9bswliwbv8d26q-imagemagick-6.9.12-14-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/sbjyv2xcip1dqh72dm5vvkzs3miia4si-imagemagick-6.9.12-14-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/65rw5chwacbxlaxixf9bswliwbv8d26q-imagemagick-6.9.12-14-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/idd76d802w9mndx6lqsfhdsy315cv1dr-imagemagick-6.9.12-14-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/idd76d802w9mndx6lqsfhdsy315cv1dr-imagemagick-6.9.12-14-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/65rw5chwacbxlaxixf9bswliwbv8d26q-imagemagick-6.9.12-14-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/sbjyv2xcip1dqh72dm5vvkzs3miia4si-imagemagick-6.9.12-14-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/idd76d802w9mndx6lqsfhdsy315cv1dr-imagemagick-6.9.12-14-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/idd76d802w9mndx6lqsfhdsy315cv1dr-imagemagick-6.9.12-14-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/sbjyv2xcip1dqh72dm5vvkzs3miia4si-imagemagick-6.9.12-14-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/sbjyv2xcip1dqh72dm5vvkzs3miia4si-imagemagick-6.9.12-14-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/65rw5chwacbxlaxixf9bswliwbv8d26q-imagemagick-6.9.12-14-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/sbjyv2xcip1dqh72dm5vvkzs3miia4si-imagemagick-6.9.12-14-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/65rw5chwacbxlaxixf9bswliwbv8d26q-imagemagick-6.9.12-14-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/65rw5chwacbxlaxixf9bswliwbv8d26q-imagemagick-6.9.12-14-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/idd76d802w9mndx6lqsfhdsy315cv1dr-imagemagick-6.9.12-14-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/idd76d802w9mndx6lqsfhdsy315cv1dr-imagemagick-6.9.12-14-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/65rw5chwacbxlaxixf9bswliwbv8d26q-imagemagick-6.9.12-14-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/idd76d802w9mndx6lqsfhdsy315cv1dr-imagemagick-6.9.12-14-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/sbjyv2xcip1dqh72dm5vvkzs3miia4si-imagemagick-6.9.12-14-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/idd76d802w9mndx6lqsfhdsy315cv1dr-imagemagick-6.9.12-14-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/65rw5chwacbxlaxixf9bswliwbv8d26q-imagemagick-6.9.12-14-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/idd76d802w9mndx6lqsfhdsy315cv1dr-imagemagick-6.9.12-14-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
--------

Result of `nixpkgs-review pr 125120` at f918478f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
substituteStream(): WARNING: pattern '/nix/store/nmpkbwavxp821prbcgyvi3q4an1z898x-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/56ljylydzlwhvxk1jj6sxa6fdvcavfyw-imagemagick-6.9.12-14-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/nmpkbwavxp821prbcgyvi3q4an1z898x-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/56ljylydzlwhvxk1jj6sxa6fdvcavfyw-imagemagick-6.9.12-14-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/nmpkbwavxp821prbcgyvi3q4an1z898x-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/56ljylydzlwhvxk1jj6sxa6fdvcavfyw-imagemagick-6.9.12-14-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/nmpkbwavxp821prbcgyvi3q4an1z898x-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/56ljylydzlwhvxk1jj6sxa6fdvcavfyw-imagemagick-6.9.12-14-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/nmpkbwavxp821prbcgyvi3q4an1z898x-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/56ljylydzlwhvxk1jj6sxa6fdvcavfyw-imagemagick-6.9.12-14-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/nmpkbwavxp821prbcgyvi3q4an1z898x-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/56ljylydzlwhvxk1jj6sxa6fdvcavfyw-imagemagick-6.9.12-14-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/nmpkbwavxp821prbcgyvi3q4an1z898x-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/56ljylydzlwhvxk1jj6sxa6fdvcavfyw-imagemagick-6.9.12-14-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/nmpkbwavxp821prbcgyvi3q4an1z898x-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/56ljylydzlwhvxk1jj6sxa6fdvcavfyw-imagemagick-6.9.12-14-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/nmpkbwavxp821prbcgyvi3q4an1z898x-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/56ljylydzlwhvxk1jj6sxa6fdvcavfyw-imagemagick-6.9.12-14-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/nmpkbwavxp821prbcgyvi3q4an1z898x-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/56ljylydzlwhvxk1jj6sxa6fdvcavfyw-imagemagick-6.9.12-14-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
