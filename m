From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmaf: 1.5.3 -> 2.1.0
Date: Thu, 31 Dec 2020 14:42:16 +0000
Message-ID: <108002.c752977148@nixpkgs.nixlore.dev>
In-Reply-To: <108002@nixpkgs.nixlore.dev>
References: <108002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108002#issuecomment-752977148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108002` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- liquidsoap
- python37Packages.baselines
- python37Packages.gym
- python37Packages.pyglet
- python37Packages.pytmx
- python37Packages.rl-coach
- python37Packages.roboschool
- python38Packages.gym
- python38Packages.pyglet
- python38Packages.pytmx
- python38Packages.roboschool
- python39Packages.gym
- python39Packages.pyglet
- python39Packages.pytmx
- python39Packages.roboschool

  1 package failed to build:

- manim

  8 packages built:

- ffmpeg-full
- handbrake
- hydron
- libvmaf
- olive-editor
- python37Packages.pydub
- python38Packages.pydub
- python39Packages.pydub

manim:
sandbox-exec: pattern serialization length 248862 exceeds maximum (65535)
