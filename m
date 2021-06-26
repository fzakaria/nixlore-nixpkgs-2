From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick6: 6.9.12-16 -> 6.9.12-17
Date: Sat, 26 Jun 2021 09:51:29 +0000
Message-ID: <128178.c868977565@nixpkgs.nixlore.dev>
In-Reply-To: <128178@nixpkgs.nixlore.dev>
References: <128178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128178#issuecomment-868977565
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128178` at adb518b5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- cataract
- cataract-unstable
- imagemagick6
- imagemagick6Big
- imagemagick6_light
- pfstools
- rss-glx

  10 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/kc4ljjcb0l68sn5cbnnhy12w0k9ikym2-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zk35gx903qm5na7bh6v2f48fiklll7dx-imagemagick-6.9.12-17-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/kc4ljjcb0l68sn5cbnnhy12w0k9ikym2-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zk35gx903qm5na7bh6v2f48fiklll7dx-imagemagick-6.9.12-17-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/kc4ljjcb0l68sn5cbnnhy12w0k9ikym2-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zk35gx903qm5na7bh6v2f48fiklll7dx-imagemagick-6.9.12-17-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/kc4ljjcb0l68sn5cbnnhy12w0k9ikym2-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zk35gx903qm5na7bh6v2f48fiklll7dx-imagemagick-6.9.12-17-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/kc4ljjcb0l68sn5cbnnhy12w0k9ikym2-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zk35gx903qm5na7bh6v2f48fiklll7dx-imagemagick-6.9.12-17-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/kc4ljjcb0l68sn5cbnnhy12w0k9ikym2-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zk35gx903qm5na7bh6v2f48fiklll7dx-imagemagick-6.9.12-17-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/kc4ljjcb0l68sn5cbnnhy12w0k9ikym2-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zk35gx903qm5na7bh6v2f48fiklll7dx-imagemagick-6.9.12-17-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/kc4ljjcb0l68sn5cbnnhy12w0k9ikym2-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/zk35gx903qm5na7bh6v2f48fiklll7dx-imagemagick-6.9.12-17-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/kc4ljjcb0l68sn5cbnnhy12w0k9ikym2-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zk35gx903qm5na7bh6v2f48fiklll7dx-imagemagick-6.9.12-17-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/kc4ljjcb0l68sn5cbnnhy12w0k9ikym2-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/zk35gx903qm5na7bh6v2f48fiklll7dx-imagemagick-6.9.12-17-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
--------

Result of `nixpkgs-review pr 128178` at adb518b5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- cataract
- cataract-unstable
- imagemagick6
- imagemagick6Big
- imagemagick6_light
- pfstools
- rss-glx

  10 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dmydwjzvwhb615lvzjmm201gq2s6q5nw-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/wh8vx14f7dzibdzsc867dz5wa89wzbf5-imagemagick-6.9.12-17-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dmydwjzvwhb615lvzjmm201gq2s6q5nw-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/wh8vx14f7dzibdzsc867dz5wa89wzbf5-imagemagick-6.9.12-17-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dmydwjzvwhb615lvzjmm201gq2s6q5nw-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/wh8vx14f7dzibdzsc867dz5wa89wzbf5-imagemagick-6.9.12-17-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dmydwjzvwhb615lvzjmm201gq2s6q5nw-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/wh8vx14f7dzibdzsc867dz5wa89wzbf5-imagemagick-6.9.12-17-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dmydwjzvwhb615lvzjmm201gq2s6q5nw-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/wh8vx14f7dzibdzsc867dz5wa89wzbf5-imagemagick-6.9.12-17-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dmydwjzvwhb615lvzjmm201gq2s6q5nw-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/wh8vx14f7dzibdzsc867dz5wa89wzbf5-imagemagick-6.9.12-17-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dmydwjzvwhb615lvzjmm201gq2s6q5nw-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/wh8vx14f7dzibdzsc867dz5wa89wzbf5-imagemagick-6.9.12-17-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dmydwjzvwhb615lvzjmm201gq2s6q5nw-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/wh8vx14f7dzibdzsc867dz5wa89wzbf5-imagemagick-6.9.12-17-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dmydwjzvwhb615lvzjmm201gq2s6q5nw-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/wh8vx14f7dzibdzsc867dz5wa89wzbf5-imagemagick-6.9.12-17-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/dmydwjzvwhb615lvzjmm201gq2s6q5nw-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/wh8vx14f7dzibdzsc867dz5wa89wzbf5-imagemagick-6.9.12-17-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:83:0:
```
   |
83 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
