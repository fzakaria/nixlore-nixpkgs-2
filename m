From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: 0.4.6 -> 0.5.0
Date: Sun, 01 Aug 2021 18:33:10 +0000
Message-ID: <132311.c890566699@nixpkgs.nixlore.dev>
In-Reply-To: <132311@nixpkgs.nixlore.dev>
References: <132311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132311#issuecomment-890566699
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132311` at 0b1cdad9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bambootracker

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/audio/bambootracker/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
