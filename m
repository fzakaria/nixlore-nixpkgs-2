From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passExtensions.pass-import: install extension script and completion
Date: Thu, 15 Apr 2021 21:25:15 +0000
Message-ID: <119571.c820741187@nixpkgs.nixlore.dev>
In-Reply-To: <119571@nixpkgs.nixlore.dev>
References: <119571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119571#issuecomment-820741187
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119571` at ec4dc7e3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- passExtensions.pass-import

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/tools/security/pass/extensions/import.nix:7:3:
```
  |
7 | , makeWrapper
  |   ^
```
--------

Result of `nixpkgs-review pr 119571` at ec4dc7e3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- passExtensions.pass-import

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/tools/security/pass/extensions/import.nix:7:3:
```
  |
7 | , makeWrapper
  |   ^
```
