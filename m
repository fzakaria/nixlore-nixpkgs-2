From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.karton-config-extractor: init at 1.0.0
Date: Wed, 14 Apr 2021 21:15:51 +0000
Message-ID: <119461.c819837988@nixpkgs.nixlore.dev>
In-Reply-To: <119461@nixpkgs.nixlore.dev>
References: <119461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119461#issuecomment-819837988
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119461` at af6a2551 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.karton-config-extractor
- python38Packages.malduck
- python39Packages.karton-config-extractor
- python39Packages.malduck

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/malduck/default.nix:10:3:
```
   |
10 | , python
   |   ^
```
--------

Result of `nixpkgs-review pr 119461` at 2cc36164 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.karton-config-extractor
- python38Packages.malduck
- python39Packages.karton-config-extractor
- python39Packages.malduck
