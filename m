From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissfft: 131 -> 131.1.0
Date: Sat, 17 Apr 2021 23:44:04 +0000
Message-ID: <119758.c821903202@nixpkgs.nixlore.dev>
In-Reply-To: <119758@nixpkgs.nixlore.dev>
References: <119758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119758#issuecomment-821903202
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119758` at 84f29a66 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- ardour_5
- kissfft
- qm-dsp

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/kissfft/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 119758` at 24e2fd54 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- ardour_5
- kissfft
- qm-dsp

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/kissfft/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
