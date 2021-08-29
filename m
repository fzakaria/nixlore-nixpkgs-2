From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] session-desktop-appimage: init at 1.7.1
Date: Sun, 29 Aug 2021 02:56:34 +0000
Message-ID: <135831.rc697946713@nixpkgs.nixlore.dev>
In-Reply-To: <135831.patch.ea1a4b35e5ad@nixpkgs.nixlore.dev>
References: <135831@nixpkgs.nixlore.dev> <135831.patch.ea1a4b35e5ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135831#discussion_r697946713
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -450,6 +450,12 @@
>      githubId = 2335822;
>      name = "Alexandre Esteves";
>    };
> +  alexnortung = {
> +    name = "alexnortung";
> +    email = "alex_nortung@live.dk ";

This should also be in a separate commit: `maintainers: add alexnortung`
```suggestion
    email = "alex_nortung@live.dk";
```
