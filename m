From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpg-tui: init at 0.1.5
Date: Mon, 31 May 2021 22:37:54 +0000
Message-ID: <125130.c851705823@nixpkgs.nixlore.dev>
In-Reply-To: <125130@nixpkgs.nixlore.dev>
References: <125130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125130#issuecomment-851705823
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125130` at 9fbce6ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gpg-tui

  1 suggestion:

- warning: unused-argument

Unused argument: `gnupg`.
Near pkgs/tools/security/gpg-tui/default.nix:4:3:
```
  |
4 | , gnupg
  |   ^
```
--------

Result of `nixpkgs-review pr 125130` at 9fbce6ae run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gpg-tui
