From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdirstat: 1.7.1 -> 1.8
Date: Tue, 14 Sep 2021 23:23:28 +0000
Message-ID: <137818.c919579823@nixpkgs.nixlore.dev>
In-Reply-To: <137818@nixpkgs.nixlore.dev>
References: <137818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137818#issuecomment-919579823
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137818` at 6140bfd7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qdirstat

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/qdirstat/default.nix:54:5:
```
   |
54 |     maintainers = with maintainers; [ ];
   |     ^
```
