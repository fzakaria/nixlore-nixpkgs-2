From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aichat: init at 0.8.0
Date: Sat, 01 Apr 2023 22:38:59 +0000
Message-ID: <222232.rc1155190439@nixpkgs.nixlore.dev>
In-Reply-To: <222232.patch.4b2d66b7be52@nixpkgs.nixlore.dev>
References: <222232@nixpkgs.nixlore.dev> <222232.patch.4b2d66b7be52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222232#discussion_r1155190439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39663,4 +39663,6 @@ with pkgs;
>    duden = callPackage ../applications/misc/duden { };
>  
>    zf = callPackage ../tools/misc/zf { };
> +
> +  aichat = callPackage ../tools/misc/aichat { };

Please sort this
