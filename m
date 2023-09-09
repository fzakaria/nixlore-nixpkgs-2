From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] denaro: 2023.8.1 -> 2023.9.1
Date: Sat, 09 Sep 2023 10:57:08 +0000
Message-ID: <254157.rc1320538666@nixpkgs.nixlore.dev>
In-Reply-To: <254157.rc1320492600@nixpkgs.nixlore.dev>
References: <254157@nixpkgs.nixlore.dev> <254157.rc1320492600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254157#discussion_r1320538666
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/denaro/default.nix b/pkgs/applications/finance/denaro/default.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , buildDotnetModule
>  , fetchFromGitHub
> +, fetchpatch

fixed in https://github.com/NixOS/nixpkgs/pull/254157/commits/331df1911c45ed8ce698a6736ae08d00aae7dab0
