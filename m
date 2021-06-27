From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiomodernforms: init at 0.1.7
Date: Sun, 27 Jun 2021 11:53:56 +0000
Message-ID: <128287.c869149203@nixpkgs.nixlore.dev>
In-Reply-To: <128287@nixpkgs.nixlore.dev>
References: <128287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128287#issuecomment-869149203
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128287` at e4067a4d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.aiomodernforms
- python39Packages.aiomodernforms

  1 suggestion:

- warning: unused-argument

Unused argument: `packaging`.
Near pkgs/development/python-modules/aiomodernforms/default.nix:6:3:
```
  |
6 | , packaging
  |   ^
```
--------

Result of `nixpkgs-review pr 128287` at a4459504 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.aiomodernforms
- python39Packages.aiomodernforms
