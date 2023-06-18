From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Separate cache and unwrapped derivations
Date: Sun, 18 Jun 2023 09:10:56 +0000
Message-ID: <238177.rc1233234939@nixpkgs.nixlore.dev>
In-Reply-To: <238177.rc1232991305@nixpkgs.nixlore.dev>
References: <238177@nixpkgs.nixlore.dev> <238177.rc1232991305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238177#discussion_r1233234939
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/flutter3/move-cache.patch b/pkgs/development/compilers/flutter/patches/flutter3/move-cache.patch

We could try to upstream the usage of $FLUTTER_CACHE_DIR tho
