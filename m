From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-xml-utils: 7.9 -> 8.0
Date: Thu, 13 May 2021 03:10:54 +0000
Message-ID: <122788.c840258931@nixpkgs.nixlore.dev>
In-Reply-To: <122788@nixpkgs.nixlore.dev>
References: <122788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122788#issuecomment-840258931
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122788` at e8e999b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- html-xml-utils

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/text/xml/html-xml-utils/default.nix:14:3:
```
   |
14 |   meta = with lib; {
   |   ^
```
