From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.contractor: 0.3.4 -> 0.3.5
Date: Mon, 26 Jul 2021 20:37:12 +0000
Message-ID: <131547.c887009721@nixpkgs.nixlore.dev>
In-Reply-To: <131547@nixpkgs.nixlore.dev>
References: <131547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131547#issuecomment-887009721
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131547` at 732e03d6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.contractor

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/services/contractor/default.nix:57:5:
```
   |
57 |     maintainers = pantheon.maintainers;
   |     ^
```
--------

Result of `nixpkgs-review pr 131547` at 732e03d6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.contractor
