From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-tui: init at 0.1.0
Date: Wed, 12 May 2021 11:16:25 +0000
Message-ID: <122699.c839689308@nixpkgs.nixlore.dev>
In-Reply-To: <122699@nixpkgs.nixlore.dev>
References: <122699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122699#issuecomment-839689308
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122699` at 3a55b18e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- steam-tui

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/games/steam-tui/default.nix:7:1:
```
  |
7 | makeWrapper,
  | ^
```
