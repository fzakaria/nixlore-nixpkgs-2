From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick6: 6.9.12-3 -> 6.9.12-8
Date: Fri, 23 Apr 2021 21:26:18 +0000
Message-ID: <120455.c825933937@nixpkgs.nixlore.dev>
In-Reply-To: <120455@nixpkgs.nixlore.dev>
References: <120455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120455#issuecomment-825933937
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120455` at 31f0207a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zh55v10khz2happzbr4r455pma0flq2n-imagemagick-6.9.12-8-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zh6kq7b6nn1x44n2hwgw5q4bajnvp2sa-imagemagick-6.9.12-8-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/dkd4plgxxlg9603hk1a333b9sbzk8ycg-imagemagick-6.9.12-8-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zh6kq7b6nn1x44n2hwgw5q4bajnvp2sa-imagemagick-6.9.12-8-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zh6kq7b6nn1x44n2hwgw5q4bajnvp2sa-imagemagick-6.9.12-8-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zh55v10khz2happzbr4r455pma0flq2n-imagemagick-6.9.12-8-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zh6kq7b6nn1x44n2hwgw5q4bajnvp2sa-imagemagick-6.9.12-8-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/dkd4plgxxlg9603hk1a333b9sbzk8ycg-imagemagick-6.9.12-8-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zh55v10khz2happzbr4r455pma0flq2n-imagemagick-6.9.12-8-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zh55v10khz2happzbr4r455pma0flq2n-imagemagick-6.9.12-8-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/dkd4plgxxlg9603hk1a333b9sbzk8ycg-imagemagick-6.9.12-8-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/dkd4plgxxlg9603hk1a333b9sbzk8ycg-imagemagick-6.9.12-8-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zh55v10khz2happzbr4r455pma0flq2n-imagemagick-6.9.12-8-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zh6kq7b6nn1x44n2hwgw5q4bajnvp2sa-imagemagick-6.9.12-8-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zh55v10khz2happzbr4r455pma0flq2n-imagemagick-6.9.12-8-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/dkd4plgxxlg9603hk1a333b9sbzk8ycg-imagemagick-6.9.12-8-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zh6kq7b6nn1x44n2hwgw5q4bajnvp2sa-imagemagick-6.9.12-8-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zh55v10khz2happzbr4r455pma0flq2n-imagemagick-6.9.12-8-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/dkd4plgxxlg9603hk1a333b9sbzk8ycg-imagemagick-6.9.12-8-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/dkd4plgxxlg9603hk1a333b9sbzk8ycg-imagemagick-6.9.12-8-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zh55v10khz2happzbr4r455pma0flq2n-imagemagick-6.9.12-8-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zh6kq7b6nn1x44n2hwgw5q4bajnvp2sa-imagemagick-6.9.12-8-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zh55v10khz2happzbr4r455pma0flq2n-imagemagick-6.9.12-8-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zh6kq7b6nn1x44n2hwgw5q4bajnvp2sa-imagemagick-6.9.12-8-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zh6kq7b6nn1x44n2hwgw5q4bajnvp2sa-imagemagick-6.9.12-8-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/dkd4plgxxlg9603hk1a333b9sbzk8ycg-imagemagick-6.9.12-8-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/dkd4plgxxlg9603hk1a333b9sbzk8ycg-imagemagick-6.9.12-8-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/dkd4plgxxlg9603hk1a333b9sbzk8ycg-imagemagick-6.9.12-8-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zh55v10khz2happzbr4r455pma0flq2n-imagemagick-6.9.12-8-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/fd77wd4zawyixrbp4imk2cxjiqqpr13k-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zh6kq7b6nn1x44n2hwgw5q4bajnvp2sa-imagemagick-6.9.12-8-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
--------

Result of `nixpkgs-review pr 120455` at 31f0207a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
substituteStream(): WARNING: pattern '/nix/store/rxhfwxflh5nc5384kqk0jf1wkqnf7i9h-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/91xpw76j0j199jm8c0wkqnhffhb9m1a2-imagemagick-6.9.12-8-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/rxhfwxflh5nc5384kqk0jf1wkqnf7i9h-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/91xpw76j0j199jm8c0wkqnhffhb9m1a2-imagemagick-6.9.12-8-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/rxhfwxflh5nc5384kqk0jf1wkqnf7i9h-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/91xpw76j0j199jm8c0wkqnhffhb9m1a2-imagemagick-6.9.12-8-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/rxhfwxflh5nc5384kqk0jf1wkqnf7i9h-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/91xpw76j0j199jm8c0wkqnhffhb9m1a2-imagemagick-6.9.12-8-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/rxhfwxflh5nc5384kqk0jf1wkqnf7i9h-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/91xpw76j0j199jm8c0wkqnhffhb9m1a2-imagemagick-6.9.12-8-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/rxhfwxflh5nc5384kqk0jf1wkqnf7i9h-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/91xpw76j0j199jm8c0wkqnhffhb9m1a2-imagemagick-6.9.12-8-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/rxhfwxflh5nc5384kqk0jf1wkqnf7i9h-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/91xpw76j0j199jm8c0wkqnhffhb9m1a2-imagemagick-6.9.12-8-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/rxhfwxflh5nc5384kqk0jf1wkqnf7i9h-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/91xpw76j0j199jm8c0wkqnhffhb9m1a2-imagemagick-6.9.12-8-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/rxhfwxflh5nc5384kqk0jf1wkqnf7i9h-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/91xpw76j0j199jm8c0wkqnhffhb9m1a2-imagemagick-6.9.12-8-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/rxhfwxflh5nc5384kqk0jf1wkqnf7i9h-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/91xpw76j0j199jm8c0wkqnhffhb9m1a2-imagemagick-6.9.12-8-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:82:0:
```
   |
82 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
