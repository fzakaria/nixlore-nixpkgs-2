From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 5.17.0 -> 5.24.0
Date: Sun, 01 Aug 2021 02:07:03 +0000
Message-ID: <132238.c890433174@nixpkgs.nixlore.dev>
In-Reply-To: <132238@nixpkgs.nixlore.dev>
References: <132238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132238#issuecomment-890433174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132238` at 598266b3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
