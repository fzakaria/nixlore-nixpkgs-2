From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framesh: init at 0.5.0-beta.20
Date: Thu, 23 Jun 2022 16:12:20 +0000
Message-ID: <175379.rc905220256@nixpkgs.nixlore.dev>
In-Reply-To: <175379@nixpkgs.nixlore.dev>
References: <175379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175379#discussion_r905220256
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -73,6 +73,8 @@ Use `configure.packages` instead.
>  
>  - A new module was added for the Saleae Logic device family, providing the options `hardware.saleae-logic.enable` and `hardware.saleae-logic.package`.
>  
> +- The `framesh` new package has been added, which lets users interact with Web3 dapps.

Another super tiny nit: "new package has been added" sounds weird. Maybe drop the "new"?
