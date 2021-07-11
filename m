From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ImageExifTool: 12.16 -> 12.29
Date: Sun, 11 Jul 2021 15:10:48 +0000
Message-ID: <129936.c877818672@nixpkgs.nixlore.dev>
In-Reply-To: <129936@nixpkgs.nixlore.dev>
References: <129936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129936#issuecomment-877818672
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129936` at 1325f262 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- mat2 <https://gist.github.com/2870bf64263be674eba0ea07777d9f78> (python38Packages.mat2)
- metadata-cleaner <https://gist.github.com/ac1eefe90f601d8c53d3fc25eee33996>
- python39Packages.mat2 <https://gist.github.com/68b97ae6bfd8a7fff1160a28fa44a734>

  1 package skipped due to time constraints:

- digikam

  11 packages built successfully:

- exiftool (perl532Packages.ImageExifTool)
- fgallery
- gcstar
- hugin
- megapixels
- pdf-redact-tools
- perl530Packages.ImageExifTool
- rapid-photo-downloader
- shutter
- styx
- timelapse-deflicker

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129936` at 1325f262 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- mat2 <https://gist.github.com/0cdcfc0b5d3e308ab9aec5e4688b7cfc> (python38Packages.mat2)
- metadata-cleaner <https://gist.github.com/4b03bc4bec703563e6c8cdc6854c08c1>
- python39Packages.mat2 <https://gist.github.com/e643e25152c455a007faf347ac918755>

  1 package skipped due to time constraints:

- digikam

  11 packages built successfully:

- exiftool (perl532Packages.ImageExifTool)
- fgallery
- gcstar
- hugin
- megapixels
- pdf-redact-tools
- perl530Packages.ImageExifTool
- rapid-photo-downloader
- shutter
- styx
- timelapse-deflicker

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
