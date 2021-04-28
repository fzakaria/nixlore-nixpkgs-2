From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ircdHybrid: 8.2.36 -> 8.2.38
Date: Wed, 28 Apr 2021 15:50:36 +0000
Message-ID: <121041.c828567064@nixpkgs.nixlore.dev>
In-Reply-To: <121041@nixpkgs.nixlore.dev>
References: <121041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121041#issuecomment-828567064
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121041` at bd64192c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ircdHybrid

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/irc/ircd-hybrid/default.nix:21:3:
```
   |
21 |   meta = {
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/irc/ircd-hybrid/default.nix:21:3:
```
   |
21 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 121041` at bd64192c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ircdHybrid
