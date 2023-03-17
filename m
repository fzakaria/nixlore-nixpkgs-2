From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocontextvars: Remove sqlalchemy dependency
Date: Fri, 17 Mar 2023 20:58:29 +0000
Message-ID: <221720.rc1140701148@nixpkgs.nixlore.dev>
In-Reply-To: <221720.rc1140699905@nixpkgs.nixlore.dev>
References: <221720@nixpkgs.nixlore.dev> <221720.rc1140699905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221720#discussion_r1140701148
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocontextvars/default.nix b/pkgs/development/python-modules/aiocontextvars/default.nix
> @@ -25,10 +24,6 @@ buildPythonPackage rec {
>      pytest-runner
>    ];

Feel free to open a new PR to resolve this,
