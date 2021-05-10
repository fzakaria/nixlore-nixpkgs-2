From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/netdata: update configuration
Date: Mon, 10 May 2021 08:19:39 +0000
Message-ID: <122423.c836351248@nixpkgs.nixlore.dev>
In-Reply-To: <122423@nixpkgs.nixlore.dev>
References: <122423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122423#issuecomment-836351248
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122423` at 85914bc0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- netdata

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/netdata/default.nix:92:5:
```
   |
92 |     maintainers = [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 122423` at 85914bc0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- netdata
