From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datree: 0.15.22 -> 1.5.25
Date: Tue, 05 Jul 2022 18:29:51 +0000
Message-ID: <179781.rc914087496@nixpkgs.nixlore.dev>
In-Reply-To: <179781.patch.f9de76b5e2f8@nixpkgs.nixlore.dev>
References: <179781@nixpkgs.nixlore.dev> <179781.patch.f9de76b5e2f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179781#discussion_r914087496
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/datree/default.nix b/pkgs/development/tools/datree/default.nix
> @@ -2,18 +2,19 @@
>  
>  buildGoModule rec {
>    pname = "datree";
> -  version = "0.15.22";
> +  version = "1.5.20";

```suggestion
  version = "1.5.25";
```
