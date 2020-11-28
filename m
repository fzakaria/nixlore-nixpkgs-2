From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 7.36 -> 7.37
Date: Sat, 28 Nov 2020 16:12:15 +0000
Message-ID: <105206.c735250365@nixpkgs.nixlore.dev>
In-Reply-To: <105206@nixpkgs.nixlore.dev>
References: <105206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105206#issuecomment-735250365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105206` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gpxsee
```
configuring
/nix/store/m40i7gdarksan1ax23vvwrq17p3pxjb3-stdenv-darwin/setup: line 89: 52208 Segmentation fault: 11  lrelease gpxsee.pro
```
