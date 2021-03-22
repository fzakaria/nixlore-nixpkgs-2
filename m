From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-hub: 2.1.0 -> 2.1.1
Date: Mon, 22 Mar 2021 09:50:20 +0000
Message-ID: <117183.c803926044@nixpkgs.nixlore.dev>
In-Reply-To: <117183@nixpkgs.nixlore.dev>
References: <117183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117183#issuecomment-803926044
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117183` at e669ec23 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- git-hub

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/version-management/git-and-tools/git-hub/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 117183` at e669ec23 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- git-hub

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/version-management/git-and-tools/git-hub/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
