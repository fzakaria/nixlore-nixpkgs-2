From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zk: 0.9.0 -> 0.11.1
Date: Thu, 21 Jul 2022 13:35:03 +0000
Message-ID: <182295.rc926683608@nixpkgs.nixlore.dev>
In-Reply-To: <182295.rc926584935@nixpkgs.nixlore.dev>
References: <182295@nixpkgs.nixlore.dev> <182295.rc926584935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182295#discussion_r926683608
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zk/default.nix b/pkgs/applications/office/zk/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -    sha256 = "sha256-AXKIi70evf581lMwfbfxm8hFCzsnhKRQgnIEZQFS75A=";
> +    sha256 = "sha256-30Vw6RGREg/ULS+eNExulHNOsOssMjXE+/tuRBQ17kI=";
>    };
>  
> -  vendorSha256 = "sha256-m7QGv8Vx776TsN7QHXtO+yl3U1D573UMZVyg1B4UeIk=";
> +  vendorSha256 = "sha256-11GzI3aEhKKTiULoWq9uIc66E3YCrW/HJQUYXRhCaek=";
>  
>    doCheck = false;

Oh, I did not notice that. I will revise it. Thank you, @jupblb !
