From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ihatemoney: remove
Date: Sun, 18 Jun 2023 10:06:29 +0000
Message-ID: <225285.rc1233243995@nixpkgs.nixlore.dev>
In-Reply-To: <225285.rc1233140233@nixpkgs.nixlore.dev>
References: <225285@nixpkgs.nixlore.dev> <225285.rc1233140233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225285#discussion_r1233243995
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
> @@ -7208,9 +7208,6 @@
>    "igraph": [
>      "setuptools"
>    ],
> -  "ihatemoney": [

my bad. Fix in https://github.com/NixOS/nixpkgs/pull/238391
