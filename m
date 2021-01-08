From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Fri, 08 Jan 2021 10:15:41 +0000
Message-ID: <108041.rc553857279@nixpkgs.nixlore.dev>
In-Reply-To: <108041.patch.fb7b08de3220@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev> <108041.patch.fb7b08de3220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#discussion_r553857279
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6933,6 +6933,8 @@ in {
>  
>    sip = callPackage ../development/python-modules/sip { };
>  
> +  sip5 = callPackage ../development/python-modules/sip5 { };

sip_5
