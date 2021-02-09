From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eiskaltdcpp: 2.2.10 -> 2.4.1
Date: Tue, 09 Feb 2021 21:23:38 +0000
Message-ID: <112555.c776253368@nixpkgs.nixlore.dev>
In-Reply-To: <112555@nixpkgs.nixlore.dev>
References: <112555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112555#issuecomment-776253368
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112555` at 7d0c7e90 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- eiskaltdcpp <https://gist.github.com/3c0b3f63f7363eb397ff141a01b86a61>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/p2p/eiskaltdcpp/default.nix:34:3:
```
   |
34 |   meta = with lib; {
   |   ^
```
