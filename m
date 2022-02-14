From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.treeo: 0.4.0 -> 0.0.9
Date: Mon, 14 Feb 2022 20:55:12 +0000
Message-ID: <159933.rc806231523@nixpkgs.nixlore.dev>
In-Reply-To: <159933.patch.83175b74683b@nixpkgs.nixlore.dev>
References: <159933@nixpkgs.nixlore.dev> <159933.patch.83175b74683b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159933#discussion_r806231523
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treex/default.nix b/pkgs/development/python-modules/treex/default.nix
> @@ -39,8 +39,6 @@ buildPythonPackage rec {
>      poetry-core
>    ];
>  
> -  buildInputs = [ jaxlib ];

Same as above - please keep it the way it is.
