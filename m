From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wander: 0.7.0 -> 0.8.0
Date: Wed, 05 Oct 2022 12:31:55 +0000
Message-ID: <189102.rc987866994@nixpkgs.nixlore.dev>
In-Reply-To: <189102.patch.f550503e68b5@nixpkgs.nixlore.dev>
References: <189102@nixpkgs.nixlore.dev> <189102.patch.f550503e68b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189102#discussion_r987866994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/wander/default.nix b/pkgs/tools/admin/wander/default.nix
> @@ -1,17 +1,33 @@
> [...]
> +  commitSHA = "94e61b57f353b7b28abf9c9d088319a2d98ecbfa";
>  
>    src = fetchFromGitHub {
>      owner = "robinovitch61";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-aQqJDUDYHoUZ6ixnY3lmFOx29QpRRke5XHFIpsA+Bnw=";
> +

```suggestion
```
