From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Sun, 08 Jan 2023 23:13:54 +0000
Message-ID: <209770.rc1064218305@nixpkgs.nixlore.dev>
In-Reply-To: <209770.patch.a6cb255f9194@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev> <209770.patch.a6cb255f9194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#discussion_r1064218305
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32319,12 +32319,15 @@ with pkgs;
>  
>    dropbox = callPackage ../applications/networking/dropbox { };
>  
> +

```suggestion
```
