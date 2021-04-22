From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ignite: init at 0.9.0
Date: Thu, 22 Apr 2021 02:47:10 +0000
Message-ID: <119261.rc618042802@nixpkgs.nixlore.dev>
In-Reply-To: <119261.patch.387665f6161c@nixpkgs.nixlore.dev>
References: <119261@nixpkgs.nixlore.dev> <119261.patch.387665f6161c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119261#discussion_r618042802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30975,4 +30977,5 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +

```suggestion
```

This will most likely cause merge conflicts somewhere.
