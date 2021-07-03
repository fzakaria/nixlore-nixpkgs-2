From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin: init at 89.0.2-1
Date: Sat, 03 Jul 2021 13:27:47 +0000
Message-ID: <129081.c873408070@nixpkgs.nixlore.dev>
In-Reply-To: <129081@nixpkgs.nixlore.dev>
References: <129081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129081#issuecomment-873408070
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129081` at 08ca5f98 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- librewolf-bin

  1 suggestion:

- warning: unused-argument

Unused argument: `makeDesktopItem`.
Near pkgs/applications/networking/browsers/librewolf-bin/default.nix:2:3:
```
  |
2 | , makeDesktopItem
  |   ^
```
