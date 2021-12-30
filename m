From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysimplegui: init at 4.55.1
Date: Thu, 30 Dec 2021 18:32:24 +0000
Message-ID: <152756.rc776830576@nixpkgs.nixlore.dev>
In-Reply-To: <152756.patch.ef6096748dde@nixpkgs.nixlore.dev>
References: <152756@nixpkgs.nixlore.dev> <152756.patch.ef6096748dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152756#discussion_r776830576
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6409,6 +6409,8 @@ in {
>  
>    pyautogui = callPackage ../development/python-modules/pyautogui { };
>  
> +  pysimplegui = callPackage ../development/python-modules/pysimplegui { };

Please put this in alphabetic order.
