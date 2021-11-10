From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carp: 0.5.0 -> 0.5.3
Date: Wed, 10 Nov 2021 10:44:19 +0000
Message-ID: <145281.rc746466402@nixpkgs.nixlore.dev>
In-Reply-To: <145281.patch.7f09664824bd@nixpkgs.nixlore.dev>
References: <145281@nixpkgs.nixlore.dev> <145281.patch.7f09664824bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145281#discussion_r746466402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/carp/default.nix b/pkgs/development/compilers/carp/default.nix
> @@ -3,13 +3,13 @@
>  haskellPackages.mkDerivation rec {
>  
>    pname = "carp";

```suggestion
  pname = "carp";
```
