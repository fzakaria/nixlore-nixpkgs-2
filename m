From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxing-cpp: init at 1.1.1
Date: Fri, 12 Mar 2021 23:44:39 +0000
Message-ID: <116117.c797816672@nixpkgs.nixlore.dev>
In-Reply-To: <116117@nixpkgs.nixlore.dev>
References: <116117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116117#issuecomment-797816672
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116117` at adaa9fce run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zxing-cpp <https://gist.github.com/9cbd9fb83e32e61cfd7762da5ba909c8>

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/development/libraries/zxing-cpp/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
