From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpair : Updated version and pytest enabled
Date: Wed, 19 May 2021 10:30:26 +0000
Message-ID: <123630.rc635112800@nixpkgs.nixlore.dev>
In-Reply-To: <123630.rc634979541@nixpkgs.nixlore.dev>
References: <123630@nixpkgs.nixlore.dev> <123630.rc634979541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123630#discussion_r635112800
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastpair/default.nix b/pkgs/development/python-modules/fastpair/default.nix
> @@ -19,9 +19,6 @@ buildPythonPackage {
>      scipy
>    ];
>  
> -  # Does not support pytest 4 https://github.com/carsonfarmer/fastpair/issues/14
> -  doCheck = false;
> -

done
