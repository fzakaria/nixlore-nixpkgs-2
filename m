From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.appcenter: 3.5.1 -> 3.6.0
Date: Sat, 17 Jul 2021 04:40:51 +0000
Message-ID: <130423.c881826478@nixpkgs.nixlore.dev>
In-Reply-To: <130423@nixpkgs.nixlore.dev>
References: <130423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130423#issuecomment-881826478
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130423` at f08f8758 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.appcenter

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/apps/appcenter/default.nix:94:5:
```
   |
94 |     maintainers = pantheon.maintainers;
   |     ^
```
--------

Result of `nixpkgs-review pr 130423` at f08f8758 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.appcenter
