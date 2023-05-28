From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: drop lib.platforms.mesaPlatforms
Date: Sun, 28 May 2023 22:00:18 +0000
Message-ID: <234491.c1566279261@nixpkgs.nixlore.dev>
In-Reply-To: <234491@nixpkgs.nixlore.dev>
References: <234491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234491#issuecomment-1566279261
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 234491` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python310Packages.moderngl
- python310Packages.moderngl-window
- python310Packages.moderngl-window.dist
- python310Packages.moderngl.dist
- python311Packages.moderngl
- python311Packages.moderngl-window
- python311Packages.moderngl-window.dist
- python311Packages.moderngl.dist

  3 packages failed to build:

- glew-egl
- glew-egl.bin
- glew-egl.dev
