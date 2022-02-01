From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infracost: 0.9.8 -> 0.9.18
Date: Tue, 01 Feb 2022 04:29:02 +0000
Message-ID: <157500.rc796255695@nixpkgs.nixlore.dev>
In-Reply-To: <157500.patch.2673dd0e2bbf@nixpkgs.nixlore.dev>
References: <157500@nixpkgs.nixlore.dev> <157500.patch.2673dd0e2bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157500#discussion_r796255695
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/infracost/default.nix b/pkgs/tools/misc/infracost/default.nix
> @@ -2,15 +2,15 @@
>  
>  buildGoModule rec {
>    pname = "infracost";
> -  version = "0.9.8";
> +  version = "0.9.16";

[v0.9.17](https://github.com/infracost/infracost/releases/tag/v0.9.17) has been released
