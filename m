From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] instaloader: init at 4.9.2
Date: Fri, 05 Aug 2022 17:51:49 +0000
Message-ID: <180851.rc939042005@nixpkgs.nixlore.dev>
In-Reply-To: <180851@nixpkgs.nixlore.dev>
References: <180851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180851#discussion_r939042005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4296,6 +4296,8 @@ in {
>  
>    installer = callPackage ../development/python-modules/installer { };
>  
> +  instaloader = callPackage ../tools/misc/instaloader { };
> +

```suggestion
```
