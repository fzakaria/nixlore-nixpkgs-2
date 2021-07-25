From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-wallpapers: 5.5.0 -> 6.0.0
Date: Sun, 25 Jul 2021 07:00:50 +0000
Message-ID: <131420.c886157165@nixpkgs.nixlore.dev>
In-Reply-To: <131420@nixpkgs.nixlore.dev>
References: <131420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131420#issuecomment-886157165
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131420` at bccaaadb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.elementary-wallpapers

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/artwork/elementary-wallpapers/default.nix:40:5:
```
   |
40 |     maintainers = pantheon.maintainers;
   |     ^
```
--------

Result of `nixpkgs-review pr 131420` at bccaaadb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.elementary-wallpapers

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/artwork/elementary-wallpapers/default.nix:40:5:
```
   |
40 |     maintainers = pantheon.maintainers;
   |     ^
```
