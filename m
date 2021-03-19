From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imbalanced-learn: 0.7.0 -> 0.8.0
Date: Fri, 19 Mar 2021 20:25:39 +0000
Message-ID: <116960.c803103694@nixpkgs.nixlore.dev>
In-Reply-To: <116960@nixpkgs.nixlore.dev>
References: <116960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116960#issuecomment-803103694
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116960` at 3c2e40c1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.imbalanced-learn <https://gist.github.com/75f575af59a6000e9a6f13c3cc4f3c77>
- python39Packages.imbalanced-learn <https://gist.github.com/dcb0b9f700afa6133f4132b7abd2a565>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/imbalanced-learn/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 116960` at a6c50aff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.imbalanced-learn <https://gist.github.com/8dc5cc335a0fb900453a6795ae6aadef>
- python39Packages.imbalanced-learn <https://gist.github.com/01917000094989d251b9e9e4949c0db4>
