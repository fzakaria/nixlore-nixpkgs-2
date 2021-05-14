From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.pomodoro: 0.18.0 -> 0.19.1
Date: Fri, 14 May 2021 21:29:14 +0000
Message-ID: <123038.c841513074@nixpkgs.nixlore.dev>
In-Reply-To: <123038@nixpkgs.nixlore.dev>
References: <123038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123038#issuecomment-841513074
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123038` at d98a8467 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnome.pomodoro

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/gnome/misc/pomodoro/default.nix:69:5:
```
   |
69 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 123038` at d98a8467 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnome.pomodoro
