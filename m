From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.hasPkgConfigModules: allow checking multiple pkg-config mods
Date: Tue, 08 Aug 2023 14:27:30 +0000
Message-ID: <247920.rc1287209061@nixpkgs.nixlore.dev>
In-Reply-To: <247920.patch.feabc3db0fa3@nixpkgs.nixlore.dev>
References: <247920@nixpkgs.nixlore.dev> <247920.patch.feabc3db0fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247920#discussion_r1287209061
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/testers.chapter.md b/doc/builders/testers.chapter.md
> @@ -1,17 +1,31 @@
> [...]
>  This chapter describes several testing builders which are available in the `testers` namespace.
> 
> -## `hasPkgConfigModule` {#tester-hasPkgConfigModule}
> +## `hasPkgConfigModules` {#tester-hasPkgConfigModules}
> 
> -Checks whether a package exposes a certain `pkg-config` module.
> +
> +[]{#tester-hasPkgConfigModule}

Tested.
