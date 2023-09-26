From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Tue, 26 Sep 2023 11:17:40 +0000
Message-ID: <222939.rc1337046596@nixpkgs.nixlore.dev>
In-Reply-To: <222939.rc1148483826@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev> <222939.rc1148483826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1337046596
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9311,6 +9311,8 @@ with pkgs;
>  
>    mjolnir = callPackage ../servers/mjolnir { };
>  
> +  draupnir = callPackage ../servers/draupnir {};
> +

Any suggestions where I'd put it then?
