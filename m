From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tvbrowser: fix, update, build from source, add small test
Date: Mon, 06 Feb 2023 21:49:44 +0000
Message-ID: <210902.rc1097956990@nixpkgs.nixlore.dev>
In-Reply-To: <210902.patch.b2fdba820a86@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev> <210902.patch.b2fdba820a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902#discussion_r1097956990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -209,6 +209,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [Xastir](https://xastir.org/index.php/Main_Page) can now access AX.25 interfaces via the `libax25` package.
>  
> +- `tvbrowser-bin` was removed, and now `tvbrowser` is built from source.

We don't really need this...
