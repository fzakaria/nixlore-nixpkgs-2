From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.datadog: 0.40.0 -> 0.40.1
Date: Tue, 13 Apr 2021 10:50:15 +0000
Message-ID: <119316.c818641603@nixpkgs.nixlore.dev>
In-Reply-To: <119316@nixpkgs.nixlore.dev>
References: <119316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119316#issuecomment-818641603
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119316` at 78af2c35 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- nixops
- python38Packages.datadog
- python38Packages.gradient
- python38Packages.gradient_statsd
- python39Packages.datadog
- python39Packages.gradient
- python39Packages.gradient_statsd

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/datadog/default.nix:55:3:
```
   |
55 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 119316` at 78af2c35 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- nixops
- python38Packages.datadog
- python38Packages.gradient
- python38Packages.gradient_statsd
- python39Packages.datadog
- python39Packages.gradient
- python39Packages.gradient_statsd

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/datadog/default.nix:55:3:
```
   |
55 |   meta = with lib; {
   |   ^
```
