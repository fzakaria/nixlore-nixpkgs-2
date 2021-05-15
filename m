From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Libwebsockets: add and use 4.2.0 as default
Date: Sat, 15 May 2021 18:20:03 +0000
Message-ID: <123137.rc632990374@nixpkgs.nixlore.dev>
In-Reply-To: <123137.patch.0891da9bf52c@nixpkgs.nixlore.dev>
References: <123137@nixpkgs.nixlore.dev> <123137.patch.0891da9bf52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123137#discussion_r632990374
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6502,8 +6502,9 @@ in
>      libwebsockets_3_1
>      libwebsockets_3_2
>      libwebsockets_4_0
> -    libwebsockets_4_1;
> -  libwebsockets = libwebsockets_3_2;
> +    libwebsockets_4_1

Also, not used.
