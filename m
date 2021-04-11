From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geonkick: 2.6.1 -> 2.8.0
Date: Sun, 11 Apr 2021 22:52:39 +0000
Message-ID: <118927.rc611257076@nixpkgs.nixlore.dev>
In-Reply-To: <118927.rc610900005@nixpkgs.nixlore.dev>
References: <118927@nixpkgs.nixlore.dev> <118927.rc610900005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118927#discussion_r611257076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17107,8 +17107,6 @@ in
>  
>    randomx = callPackage ../development/libraries/randomx { };
>  
> -  redkite = callPackage ../development/libraries/redkite { };

> You mean a message saying it's been removed?

yes.

> Redkite was written for geonkick so I'm pretty sure no one has or wants it installed standalone.

Please do it anyway. :)
