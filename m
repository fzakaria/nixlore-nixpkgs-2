From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc: 0.2.1 -> 0.3.0
Date: Thu, 05 Aug 2021 18:18:32 +0000
Message-ID: <132764.c893680520@nixpkgs.nixlore.dev>
In-Reply-To: <132764@nixpkgs.nixlore.dev>
References: <132764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132764#issuecomment-893680520
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132764` at bfc535c5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- labwc

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/window-managers/labwc/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
