From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: init at 0.13.0-2
Date: Fri, 20 Oct 2023 09:34:53 +0000
Message-ID: <259753.rc1366729263@nixpkgs.nixlore.dev>
In-Reply-To: <259753.rc1364717585@nixpkgs.nixlore.dev>
References: <259753@nixpkgs.nixlore.dev> <259753.rc1364717585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259753#discussion_r1366729263
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24458,6 +24458,8 @@ with pkgs;
>  
>    onedrive = callPackage ../applications/networking/sync/onedrive { };
>  
> +  onedriver = callPackage ../applications/networking/onedriver { };

Done! Thank you for your review :)
