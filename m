From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-05-22 -> 2021-05-26
Date: Fri, 28 May 2021 21:01:34 +0000
Message-ID: <124761.rc641813270@nixpkgs.nixlore.dev>
In-Reply-To: <124761.rc641710117@nixpkgs.nixlore.dev>
References: <124761@nixpkgs.nixlore.dev> <124761.rc641710117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124761#discussion_r641813270
X-GitHub-Login: fabaff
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

@r-ryantm is not monitoring the upstream repo. Thus, it will take some time till the PRs for the latest release are showing-up.
