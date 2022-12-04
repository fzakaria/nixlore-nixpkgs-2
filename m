From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_22: init at 22.0.0
Date: Sun, 04 Dec 2022 15:03:47 +0000
Message-ID: <204464.rc1038985511@nixpkgs.nixlore.dev>
In-Reply-To: <204464.patch.5fcf830153e0@nixpkgs.nixlore.dev>
References: <204464@nixpkgs.nixlore.dev> <204464.patch.5fcf830153e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204464#discussion_r1038985511
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16497,7 +16497,8 @@ with pkgs;
>      electron_18
>      electron_19
>      electron_20
> -    electron_21;
> +    electron_21
> +    electron_22;

I am not an Electron user; however, does this major update  break anything? Or is it backwards-compatible?
