From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpxsee:_7.37_=E2=86=92_8.0?=
Date: Tue, 29 Dec 2020 00:39:56 +0000
Message-ID: <107854.c751906906@nixpkgs.nixlore.dev>
In-Reply-To: <107854@nixpkgs.nixlore.dev>
References: <107854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107854#issuecomment-751906906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107854` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gpxsee
```
  patching file src/GUI/app.cpp
  configuring
  /nix/store/16j84qknh7x396qj1g81n63801s3wjis-stdenv-darwin/setup: line 89: 22415 Segmentation fault: 11  lrelease gpxsee.pro
```
