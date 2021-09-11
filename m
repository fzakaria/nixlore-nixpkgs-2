From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Add python3Packages.jeepney as dependency
Date: Sat, 11 Sep 2021 02:15:45 +0000
Message-ID: <137331.c917320805@nixpkgs.nixlore.dev>
In-Reply-To: <137331@nixpkgs.nixlore.dev>
References: <137331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137331#issuecomment-917320805
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137331` at 0f54dbf5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- calibre

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/applications/misc/calibre/default.nix:4:3:
```
  |
4 | , fetchFromGitHub
  |   ^
```
--------

Result of `nixpkgs-review pr 137331` at 0f54dbf5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- calibre
