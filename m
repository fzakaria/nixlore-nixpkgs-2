From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest-randomly: 3.6.0 -> 3.10.1
Date: Thu, 01 Jul 2021 05:38:47 +0000
Message-ID: <123573.rc661988925@nixpkgs.nixlore.dev>
In-Reply-To: <123573.rc661865955@nixpkgs.nixlore.dev>
References: <123573@nixpkgs.nixlore.dev> <123573.rc661865955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123573#discussion_r661988925
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -965,8 +965,6 @@ in {
>  
>    backports-datetime-fromisoformat = callPackage ../development/python-modules/backports-datetime-fromisoformat { };
>  
> -  backports-entry-points-selectable = callPackage ../development/python-modules/backports-entry-points-selectable { };

forgot that now exists
