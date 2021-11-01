From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_scala=5F2=5F13:_2.13.6_=E2=86=92_2.13.7?=
Date: Mon, 01 Nov 2021 22:19:48 +0000
Message-ID: <144159.c956742135@nixpkgs.nixlore.dev>
In-Reply-To: <144159@nixpkgs.nixlore.dev>
References: <144159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144159#issuecomment-956742135
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested on NixOS: 

```
env NIX_PATH="nixpkgs=$PWD" nix-shell -p scala_2_13

[nix-shell:~/Development/Open/nixpkgs]$ scala -version
Scala code runner version 2.13.7 -- Copyright 2002-2021, LAMP/EPFL and Lightbend, Inc.
```
