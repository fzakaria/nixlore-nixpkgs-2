From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitlbee-facebook: Add agent version bump patch
Date: Thu, 11 Feb 2021 12:15:11 +0000
Message-ID: <112760.c777410130@nixpkgs.nixlore.dev>
In-Reply-To: <112760@nixpkgs.nixlore.dev>
References: <112760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112760#issuecomment-777410130
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112760` at a74e48c6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bitlbee-facebook <https://gist.github.com/bff39f86700f0e85ffec7f256397cdca>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
