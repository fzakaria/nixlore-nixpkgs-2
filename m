From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hsqldb: 2.5.1 -> 2.6.0
Date: Thu, 25 Mar 2021 10:03:20 +0000
Message-ID: <117568.c806519847@nixpkgs.nixlore.dev>
In-Reply-To: <117568@nixpkgs.nixlore.dev>
References: <117568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117568#issuecomment-806519847
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117568` at f9ce82fa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hsqldb

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/java/hsqldb/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 117568` at f9ce82fa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hsqldb

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/java/hsqldb/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
