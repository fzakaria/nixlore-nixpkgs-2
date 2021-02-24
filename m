From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4cplus: 2.0.5 -> 2.0.6
Date: Wed, 24 Feb 2021 06:57:53 +0000
Message-ID: <114207.c784840094@nixpkgs.nixlore.dev>
In-Reply-To: <114207@nixpkgs.nixlore.dev>
References: <114207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114207#issuecomment-784840094
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114207` at ba02fd22 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- kea <https://gist.github.com/fafac557d4b4e9ea81cdb48233ac8967>
- log4cplus <https://gist.github.com/86056c056d2195c50db52e76be59867c>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/log4cplus/default.nix:14:3:
```
   |
14 |   meta = {
   |   ^
```
