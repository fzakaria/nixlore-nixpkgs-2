From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 20.6.0 -> 21.1.0
Date: Tue, 09 Mar 2021 19:20:38 +0000
Message-ID: <115580.c794335465@nixpkgs.nixlore.dev>
In-Reply-To: <115580@nixpkgs.nixlore.dev>
References: <115580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115580#issuecomment-794335465
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115580` at 475ea5da run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- smplayer <https://gist.github.com/28f9d7955bf96d6bb7175d60bd71cdda>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/video/smplayer/default.nix:19:3:
```
   |
19 |   meta = {
   |   ^
```
