From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Tue, 22 Mar 2022 18:53:54 +0000
Message-ID: <165297.rc832520827@nixpkgs.nixlore.dev>
In-Reply-To: <165297.patch.3bc519625207@nixpkgs.nixlore.dev>
References: <165297@nixpkgs.nixlore.dev> <165297.patch.3bc519625207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165297#discussion_r832520827
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gosmore/default.nix b/pkgs/applications/misc/gosmore/default.nix
> @@ -1,10 +1,10 @@
>  { lib, stdenv, fetchsvn, libxml2, gtk2, curl, pkg-config } :
>  
>  let
> -  version = "31801";
>  in

```suggestion
```
