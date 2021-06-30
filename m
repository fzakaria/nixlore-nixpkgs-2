From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.19.5 -> 0.20.0
Date: Wed, 30 Jun 2021 10:53:57 +0000
Message-ID: <128759.c871299447@nixpkgs.nixlore.dev>
In-Reply-To: <128759@nixpkgs.nixlore.dev>
References: <128759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128759#issuecomment-871299447
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128759` at 09ccbff7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- rizin
- tree-sitter

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/tools/parsing/tree-sitter/default.nix:5:3:
```
  |
5 | , fetchurl
  |   ^
```
--------

Result of `nixpkgs-review pr 128759` at 09ccbff7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- cutter
- rizin
- tree-sitter

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/tools/parsing/tree-sitter/default.nix:5:3:
```
  |
5 | , fetchurl
  |   ^
```
