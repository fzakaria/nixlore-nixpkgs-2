From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-emoji: 2.028 -> 2.034
Date: Wed, 03 Nov 2021 20:23:28 +0000
Message-ID: <144298.rc742302396@nixpkgs.nixlore.dev>
In-Reply-To: <144298.patch.748543bfd773@nixpkgs.nixlore.dev>
References: <144298@nixpkgs.nixlore.dev> <144298.patch.748543bfd773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144298#discussion_r742302396
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -166,7 +166,7 @@ in
>        homepage = "https://github.com/googlefonts/noto-emoji";
>        license = with licenses; [ ofl asl20 ];
>        platforms = platforms.all;
> -      maintainers = with maintainers; [ mathnerd314 ];
> +      maintainers = with maintainers; [ mathnerd314 sternenseemann ];

Fine with me. I don't have much time for NixOS these days.
