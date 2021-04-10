From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/freebsd/cc: make overrideable fixing nixpkgs eval
Date: Sat, 10 Apr 2021 19:36:45 +0000
Message-ID: <119076.c817192291@nixpkgs.nixlore.dev>
In-Reply-To: <119076@nixpkgs.nixlore.dev>
References: <119076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119076#issuecomment-817192291
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-instantiate -A nix .                
error: cannot coerce null to a string, at /data/nixpkgs/pkgs/development/tools/build-managers/cmake/default.nix:61:18
(use '--show-trace' to show detailed location information)
```
