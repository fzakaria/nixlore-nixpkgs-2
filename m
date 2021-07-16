From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-photos: 2.7.0 -> 2.7.1
Date: Fri, 16 Jul 2021 06:59:00 +0000
Message-ID: <130339.c881223493@nixpkgs.nixlore.dev>
In-Reply-To: <130339@nixpkgs.nixlore.dev>
References: <130339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130339#issuecomment-881223493
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130339` at bca37405 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.elementary-photos

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/apps/elementary-photos/default.nix:108:5:
```
    |
108 |     maintainers = pantheon.maintainers;
    |     ^
```
--------

Result of `nixpkgs-review pr 130339` at bca37405 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.elementary-photos
