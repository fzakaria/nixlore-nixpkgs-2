From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-music: 5.0.5 -> 5.1.0
Date: Fri, 16 Jul 2021 07:01:25 +0000
Message-ID: <130338.c881224633@nixpkgs.nixlore.dev>
In-Reply-To: <130338@nixpkgs.nixlore.dev>
References: <130338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130338#issuecomment-881224633
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130338` at d0e07c38 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.elementary-music

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/apps/elementary-music/default.nix:100:5:
```
    |
100 |     maintainers = pantheon.maintainers;
    |     ^
```
--------

Result of `nixpkgs-review pr 130338` at d0e07c38 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.elementary-music
