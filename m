From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thedesk: update electron
Date: Mon, 09 May 2022 10:02:28 +0000
Message-ID: <172153.rc867845861@nixpkgs.nixlore.dev>
In-Reply-To: <172153.patch.52310fb50cc3@nixpkgs.nixlore.dev>
References: <172153@nixpkgs.nixlore.dev> <172153.patch.52310fb50cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172153#discussion_r867845861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10828,7 +10828,7 @@ with pkgs;
>    thc-ipv6 = callPackage ../tools/security/thc-ipv6 { };
>  
>    thedesk = callPackage ../applications/misc/thedesk {
> -    electron = electron_14;
> +    electron = electron_18;
>    };

```suggestion
```
