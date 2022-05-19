From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.8 -> 6.9
Date: Thu, 19 May 2022 17:28:24 +0000
Message-ID: <173175.rc877336781@nixpkgs.nixlore.dev>
In-Reply-To: <173175.patch.d0362198f035@nixpkgs.nixlore.dev>
References: <173175@nixpkgs.nixlore.dev> <173175.patch.d0362198f035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173175#discussion_r877336781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -69,7 +69,7 @@ let
>      boto3
>    ];
>  
> -  # override necessary on pgadmin4 6.8
> +  # override necessary on pgadmin4 6.8 and 6.9

```suggestion
  # override necessary on pgadmin4 6.9
```
