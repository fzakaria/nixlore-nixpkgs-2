From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werf: 1.2.117 -> 1.2.120
Date: Tue, 05 Jul 2022 20:11:20 +0000
Message-ID: <179901.rc914165999@nixpkgs.nixlore.dev>
In-Reply-To: <179901.patch.474863c8d2f0@nixpkgs.nixlore.dev>
References: <179901@nixpkgs.nixlore.dev> <179901.patch.474863c8d2f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179901#discussion_r914165999
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/werf/default.nix b/pkgs/applications/networking/cluster/werf/default.nix
> @@ -9,16 +9,16 @@
>  
>  buildGoModule rec {
>    pname = "werf";
> -  version = "1.2.117";
> +  version = "1.2.119";

```suggestion
  version = "1.2.120";
```
