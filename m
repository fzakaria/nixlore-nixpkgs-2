From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysvinit: 2.99 -> 3.00
Date: Wed, 22 Sep 2021 07:45:50 +0000
Message-ID: <138915.c924671784@nixpkgs.nixlore.dev>
In-Reply-To: <138915@nixpkgs.nixlore.dev>
References: <138915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138915#issuecomment-924671784
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138915` at 8d109b4f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sysvinit
- sysvtools

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/sysvinit/default.nix:39:3:
```
   |
39 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 138915` at 8d109b4f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sysvinit
- sysvtools

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/sysvinit/default.nix:39:3:
```
   |
39 |   meta = {
   |   ^
```
