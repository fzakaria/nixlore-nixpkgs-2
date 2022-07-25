From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbreader: remove
Date: Mon, 25 Jul 2022 15:38:05 +0000
Message-ID: <182330.rc929028717@nixpkgs.nixlore.dev>
In-Reply-To: <182330.patch.387e0073f11c@nixpkgs.nixlore.dev>
References: <182330@nixpkgs.nixlore.dev> <182330.patch.387e0073f11c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182330#discussion_r929028717
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -408,6 +408,7 @@ mapAliases ({
>    facette = throw "facette has been removed"; # Added 2020-01-06
>    fast-neural-doodle = throw "fast-neural-doodle has been removed, as the upstream project has been abandoned"; # Added 2020-03-28
>    fastnlo = fastnlo_toolkit; # Added 2021-04-24
> +  fbreader = throw "fbread has been removed, as the upstream project has been archived"; # Added 2022-05-26

typo
