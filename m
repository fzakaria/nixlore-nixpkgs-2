From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_treewide:_sha512_=E2=86=92_hash?=
Date: Fri, 22 Sep 2023 05:07:36 +0000
Message-ID: <255512.rc1333879564@nixpkgs.nixlore.dev>
In-Reply-To: <255512.r1639145360@nixpkgs.nixlore.dev>
References: <255512@nixpkgs.nixlore.dev> <255512.r1639145360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255512#discussion_r1333879564
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/sha-to-SRI.py b/maintainers/scripts/sha-to-SRI.py
> @@ -0,0 +1,228 @@
> +#!/usr/bin/env nix-shell

rename the file to `sha-to-sri.py`.
