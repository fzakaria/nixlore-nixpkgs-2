From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] babeld: 1.9.2 -> 1.10
Date: Tue, 27 Apr 2021 11:52:22 +0000
Message-ID: <120791.rc621134253@nixpkgs.nixlore.dev>
In-Reply-To: <120791.patch.d0b3735c0e1d@nixpkgs.nixlore.dev>
References: <120791@nixpkgs.nixlore.dev> <120791.patch.d0b3735c0e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120791#discussion_r621134253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/babeld/default.nix b/pkgs/tools/networking/babeld/default.nix
> @@ -27,7 +19,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://www.pps.univ-paris-diderot.fr/~jch/software/babel/";

```suggestion
    homepage = "https://www.irif.fr/~jch/software/babel/";
```
