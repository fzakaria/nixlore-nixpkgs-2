From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ledgerwallet: init at 0.1.2
Date: Sun, 22 Nov 2020 05:14:04 +0000
Message-ID: <104506.rc528284023@nixpkgs.nixlore.dev>
In-Reply-To: <104506.patch.9d3c9785effc@nixpkgs.nixlore.dev>
References: <104506@nixpkgs.nixlore.dev> <104506.patch.9d3c9785effc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104506#discussion_r528284023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ledgerwallet/default.nix b/pkgs/development/python-modules/ledgerwallet/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, construct
> +, ecdsa
> +, hidapi
> +, intelhex
> +, pillow
> +, protobuf
> +, requests
> +, tabulate

```suggestion
, tabulate
, darwin
```
