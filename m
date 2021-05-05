From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-music: 0.11.11 -> 0.11.12
Date: Wed, 05 May 2021 18:05:26 +0000
Message-ID: <121820.c832897863@nixpkgs.nixlore.dev>
In-Reply-To: <121820@nixpkgs.nixlore.dev>
References: <121820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121820#issuecomment-832897863
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121820` at 145ca475 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sublime-music

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/audio/sublime-music/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 121820` at 145ca475 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sublime-music

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/audio/sublime-music/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
