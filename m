From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchzip: accept urls
Date: Mon, 05 Apr 2021 05:40:21 +0000
Message-ID: <118530.c813197812@nixpkgs.nixlore.dev>
In-Reply-To: <118530@nixpkgs.nixlore.dev>
References: <118530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118530#issuecomment-813197812
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118530` at d930042c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- paratype-pt-mono
- paratype-pt-sans
- paratype-pt-serif
- sublime

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/sublime/2/default.nix:60:3:
```
   |
60 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 118530` at d930042c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- paratype-pt-mono
- paratype-pt-sans
- paratype-pt-serif
