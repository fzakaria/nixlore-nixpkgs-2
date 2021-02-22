From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.batchgenerators: 0.20.1 -> 0.21
Date: Mon, 22 Feb 2021 19:25:58 +0000
Message-ID: <114025.c783614940@nixpkgs.nixlore.dev>
In-Reply-To: <114025@nixpkgs.nixlore.dev>
References: <114025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114025#issuecomment-783614940
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114025` at 7bceebee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.batchgenerators <https://gist.github.com/8907cf732a4085ec9cb4ea1f86fa8cfb>
- python38Packages.batchgenerators <https://gist.github.com/2c9d7341dd3f802ea7792b53c6a97e33>
- python39Packages.batchgenerators <https://gist.github.com/17e79a7c4107bfbfaf6a561065b81bf0>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/batchgenerators/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 114025` at 7bceebee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.batchgenerators <https://gist.github.com/878e2e2c15f7a16dfe824a75824f5609>
- python38Packages.batchgenerators <https://gist.github.com/ea75110e6ac8044f646c9ee4db255c2d>
- python39Packages.batchgenerators <https://gist.github.com/a211126868ab6c707da6bca15c9fe533>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/batchgenerators/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
