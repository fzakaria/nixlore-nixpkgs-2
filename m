From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eiskaltdcpp: remove build dependency from boost
Date: Sat, 20 Mar 2021 01:22:42 +0000
Message-ID: <116998.c803215881@nixpkgs.nixlore.dev>
In-Reply-To: <116998@nixpkgs.nixlore.dev>
References: <116998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116998#issuecomment-803215881
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116998` at b8e5b014 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- eiskaltdcpp <https://gist.github.com/e8031a267fdf17d60e0a59241aea8925>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/p2p/eiskaltdcpp/default.nix:36:3:
```
   |
36 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 116998` at b8e5b014 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- eiskaltdcpp <https://gist.github.com/6ffe1b42ec374e57dddb5c7f1cf0e04c>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/p2p/eiskaltdcpp/default.nix:36:3:
```
   |
36 |   meta = with lib; {
   |   ^
```
