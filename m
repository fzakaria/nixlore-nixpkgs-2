From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aribb25: init at 0.2.7
Date: Fri, 02 Oct 2020 01:55:30 +0000
Message-ID: <96553.rc498589079@nixpkgs.nixlore.dev>
In-Reply-To: <96553.rc498521733@nixpkgs.nixlore.dev>
References: <96553@nixpkgs.nixlore.dev> <96553.rc498521733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96553#discussion_r498589079
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4583,7 +4583,7 @@ in
>  
>    isync = callPackage ../tools/networking/isync { };
>  
> -  itm-tools = callPackage ../development/tools/misc/itm-tools { };

I did a rebase to fix merge conflicts, and it seems the whitespace issues are now gone.
