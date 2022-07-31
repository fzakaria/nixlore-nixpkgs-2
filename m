From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] besu: 21.10.8 -> 22.4.3
Date: Sun, 31 Jul 2022 20:35:33 +0000
Message-ID: <180335.rc934036167@nixpkgs.nixlore.dev>
In-Reply-To: <180335.patch.cd7b4c19515f@nixpkgs.nixlore.dev>
References: <180335@nixpkgs.nixlore.dev> <180335.patch.cd7b4c19515f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180335#discussion_r934036167
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/besu/default.nix b/pkgs/applications/blockchains/besu/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "besu";
> -  version = "21.10.8";
> +  version = "22.4.3";

```suggestion
  version = "22.4.4";
```

A new version is out. Please update.
