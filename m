From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add VS Code extensions
Date: Sat, 13 Feb 2021 16:36:15 +0000
Message-ID: <113013.c778642421@nixpkgs.nixlore.dev>
In-Reply-To: <113013@nixpkgs.nixlore.dev>
References: <113013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113013#issuecomment-778642421
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113013` at 13ddf3a3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vscode-extensions.wholroyd.vscode-jinja

  1 package built:

- vscode-extensions.tomoki1207.pdf <https://gist.github.com/27ddb0d24d9ea77f6d60345deab31036>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vscode-extensions/default.nix:699:9:
```
    |
699 |         meta = {
    |         ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vscode-extensions/default.nix:768:9:
```
    |
768 |         meta = {
    |         ^
```
