From: "codyps" <codyps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vid-stab: 1.1.0 -> unstable-2022-05-30, fix linking against it with clang
Date: Wed, 24 Aug 2022 01:05:38 +0000
Message-ID: <188087.c1225046198@nixpkgs.nixlore.dev>
In-Reply-To: <188087@nixpkgs.nixlore.dev>
References: <188087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188087#issuecomment-1225046198
X-GitHub-Login: codyps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 188087` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- arcanPackages.arcan
- arcanPackages.xarcan
- handbrake
- liquidsoap
- manim
- media-downloader
- python310Packages.dm-sonnet
- python310Packages.pyglet
- python310Packages.pytmx
- python310Packages.tensorflow-datasets
- python39Packages.dm-sonnet
- python39Packages.pyglet
- python39Packages.pytmx
- python39Packages.tensorflow-datasets

  2 packages failed to build:

- corrscope
- jellyfin

  6 packages built:

- ffmpeg-full (arcanPackages.ffmpeg)
- ffmpeg_5-full
- olive-editor
- python310Packages.pydub
- python39Packages.pydub
- vid-stab
