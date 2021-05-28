From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-05-22 -> 2021-05-26
Date: Fri, 28 May 2021 17:35:15 +0000
Message-ID: <124761.rc641710117@nixpkgs.nixlore.dev>
In-Reply-To: <124761.patch.698d79fd76d2@nixpkgs.nixlore.dev>
References: <124761@nixpkgs.nixlore.dev> <124761.patch.698d79fd76d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124761#discussion_r641710117
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "exploitdb";
> -  version = "2021-05-22";
> +  version = "2021-05-26";

```suggestion
  version = "2021-05-28";
```
