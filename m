From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_binutils:_2.35.1_=E2=86=92_2.35.2?=
Date: Sun, 17 Oct 2021 23:32:18 +0000
Message-ID: <142012.c945216953@nixpkgs.nixlore.dev>
In-Reply-To: <142012@nixpkgs.nixlore.dev>
References: <142012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142012#issuecomment-945216953
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch applies, 2.35.2 works in general.

```
[nix-shell:~/Development/Open/nixpkgs]$ which readelf 
/nix/store/jpzs7j056wvgsd11wv100c3i2dw7gbig-binutils-2.35.2/bin/readelf

[nix-shell:~/Development/Open/nixpkgs]$ readelf --version
GNU readelf (GNU Binutils) 2.35.2
Copyright (C) 2020 Free Software Foundation, Inc.
```
