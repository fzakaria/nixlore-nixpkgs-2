From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Mon, 16 May 2022 17:58:56 +0000
Message-ID: <173141.rc874010054@nixpkgs.nixlore.dev>
In-Reply-To: <173141.patch.55c1e633aa3e@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.patch.55c1e633aa3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r874010054
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vaa/default.nix b/pkgs/development/python-modules/vaa/default.nix
> @@ -0,0 +1,55 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +
> +  #build

```suggestion
  # build
```
