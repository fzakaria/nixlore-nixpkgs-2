From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcompare: 4.4.4.27058 -> 4.4.6.27348 https://www.scootersoftware.com/download/v4changelog
Date: Thu, 08 Jun 2023 06:17:25 +0000
Message-ID: <232504.rc1222506360@nixpkgs.nixlore.dev>
In-Reply-To: <232504.patch.9ce215945942@nixpkgs.nixlore.dev>
References: <232504@nixpkgs.nixlore.dev> <232504.patch.9ce215945942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232504#discussion_r1222506360
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
> @@ -4,19 +4,19 @@
>  
>  let
>    pname = "bcompare";
> -  version = "4.4.4.27058";
> +  version = "4.4.6.27348";

builds with: **version = "4.4.6.27483";**
