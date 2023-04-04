From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.distlib: remove unnecessary and unreproducible exe's
Date: Tue, 04 Apr 2023 15:58:31 +0000
Message-ID: <224670.rc1157464984@nixpkgs.nixlore.dev>
In-Reply-To: <224670.rc1157462889@nixpkgs.nixlore.dev>
References: <224670@nixpkgs.nixlore.dev> <224670.rc1157462889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224670#discussion_r1157464984
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distlib/default.nix b/pkgs/development/python-modules/distlib/default.nix
> @@ -39,4 +43,3 @@ buildPythonPackage rec {
>      maintainers = with maintainers; [ lnl7 ];
>    };
>  }
> -

the extra, github would show a :red_circle:  if it was the only one
