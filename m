From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notsodeep: init at 2019.5.29
Date: Sun, 20 Dec 2020 13:30:04 +0000
Message-ID: <107254.rc546377472@nixpkgs.nixlore.dev>
In-Reply-To: <107254.patch.b4e6563868ea@nixpkgs.nixlore.dev>
References: <107254@nixpkgs.nixlore.dev> <107254.patch.b4e6563868ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107254#discussion_r546377472
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28966,4 +28968,5 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +

Don't add the newline here
