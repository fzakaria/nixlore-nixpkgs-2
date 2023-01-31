From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add superherointj
Date: Tue, 31 Jan 2023 10:43:02 +0000
Message-ID: <213750.rc1091748767@nixpkgs.nixlore.dev>
In-Reply-To: <213750.patch.4a3a31a70d89@nixpkgs.nixlore.dev>
References: <213750@nixpkgs.nixlore.dev> <213750.patch.4a3a31a70d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213750#discussion_r1091748767
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13990,6 +13990,13 @@
>      githubId = 2666479;
>      name = "Y Nguyen";
>    };
> +  superherointj = {
> +    name = "Sérgio G.";
> +    email = "5861043+superherointj@users.noreply.github.com";

Use of `users.noreply.github.com` is discouraged as in `lib/tests/maintainers.nix`
