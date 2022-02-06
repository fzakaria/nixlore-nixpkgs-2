From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd, game-music-emu: fix aarch64-darwin build
Date: Sun, 06 Feb 2022 19:29:13 +0000
Message-ID: <147646.c1030898044@nixpkgs.nixlore.dev>
In-Reply-To: <147646@nixpkgs.nixlore.dev>
References: <147646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147646#issuecomment-1030898044
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 147646` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- corrscope
- olive-editor
- python39Packages.tensorflow-datasets

  1 package failed to build:

- handbrake

  8 packages built:

- arcan.ffmpeg
- game-music-emu
- manim
- mpd
- mpd-small
- python310Packages.pydub
- python39Packages.pydub
- restream
