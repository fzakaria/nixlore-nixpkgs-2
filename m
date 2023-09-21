From: "nicegamer7" <nicegamer7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3bar-river: init at 0.1.3
Date: Thu, 21 Sep 2023 14:33:10 +0000
Message-ID: <256425.rc1333163085@nixpkgs.nixlore.dev>
In-Reply-To: <256425.rc1332532360@nixpkgs.nixlore.dev>
References: <256425@nixpkgs.nixlore.dev> <256425.rc1332532360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256425#discussion_r1333163085
X-GitHub-Login: nicegamer7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32978,6 +32978,8 @@ with pkgs;
>  
>    multilockscreen = callPackage ../misc/screensavers/multilockscreen { };
>  
> +  i3bar-river = callPackage ../applications/misc/i3bar-river { };

Done, could you take another look?
