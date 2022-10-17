From: "codyps" <codyps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: enable videotoolbox for hw accelerated encode on darwin
Date: Mon, 17 Oct 2022 01:42:30 +0000
Message-ID: <192175.c1280155336@nixpkgs.nixlore.dev>
In-Reply-To: <192175@nixpkgs.nixlore.dev>
References: <192175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192175#issuecomment-1280155336
X-GitHub-Login: codyps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 192175` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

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

  1 package failed to build:

- jellyfin

  6 packages built:

- ffmpeg-full (arcanPackages.ffmpeg)
- corrscope
- ffmpeg_5-full
- olive-editor
- python310Packages.pydub
- python39Packages.pydub
