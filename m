From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-calculator: 1.6.0 -> 1.6.1
Date: Wed, 19 May 2021 16:04:06 +0000
Message-ID: <123691.c844246705@nixpkgs.nixlore.dev>
In-Reply-To: <123691@nixpkgs.nixlore.dev>
References: <123691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123691#issuecomment-844246705
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123691` at dd55fbe4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- pantheon.elementary-calculator
- tests.trivial

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/apps/elementary-calculator/default.nix:68:5:
```
   |
68 |     maintainers = pantheon.maintainers;
   |     ^
```
--------

Result of `nixpkgs-review pr 123691` at dd55fbe4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pantheon.elementary-calculator
