From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wonderdraft: init at 1.1.7.3
Date: Sat, 09 Sep 2023 19:19:32 +0000
Message-ID: <253035.rc1320633747@nixpkgs.nixlore.dev>
In-Reply-To: <253035.rc1320629557@nixpkgs.nixlore.dev>
References: <253035@nixpkgs.nixlore.dev> <253035.rc1320629557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253035#discussion_r1320633747
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36706,6 +36706,8 @@ with pkgs;
>  
>    wofi-emoji = callPackage ../applications/misc/wofi-emoji { };
>  
> +  wonderdraft = callPackage ../applications/graphics/wonderdraft {  };

Done.
