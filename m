From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saga: 7.9.0 -> 7.9.1
Date: Tue, 14 Sep 2021 11:04:11 +0000
Message-ID: <137779.c919046057@nixpkgs.nixlore.dev>
In-Reply-To: <137779@nixpkgs.nixlore.dev>
References: <137779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137779#issuecomment-919046057
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137779` at 44d045f7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- saga

  1 suggestion:

- warning: unused-argument

Unused argument: `hdf4`.
Near pkgs/applications/gis/saga/default.nix:23:3:
```
   |
23 | , hdf4
   |   ^
```
