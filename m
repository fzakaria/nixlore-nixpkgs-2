From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] efm-langserver: init at 0.0.31
Date: Sat, 01 May 2021 12:51:38 +0000
Message-ID: <121384.c830627799@nixpkgs.nixlore.dev>
In-Reply-To: <121384@nixpkgs.nixlore.dev>
References: <121384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121384#issuecomment-830627799
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121384` at cca4c6cb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- efm-langserver

  1 suggestion:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/tools/efm-langserver/default.nix:20:16:
```
   |
20 |     homepage = https://github.com/mattn/efm-langserver;
   |                ^
```
--------

Result of `nixpkgs-review pr 121384` at cca4c6cb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- efm-langserver

  1 suggestion:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/tools/efm-langserver/default.nix:20:16:
```
   |
20 |     homepage = https://github.com/mattn/efm-langserver;
   |                ^
```
