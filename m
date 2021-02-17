From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.labgrid: init at 0.3.1
Date: Wed, 17 Feb 2021 12:24:17 +0000
Message-ID: <110717.rc577568323@nixpkgs.nixlore.dev>
In-Reply-To: <110717.patch.66936d3a2cf2@nixpkgs.nixlore.dev>
References: <110717@nixpkgs.nixlore.dev> <110717.patch.66936d3a2cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110717#discussion_r577568323
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +, pytest-dependency
> +, pytest-mock
> +, pyudev
> +, pyusb
> +, pyyaml
> +, requests
> +, setuptools-scm
> +, xmodem }:

```suggestion
, xmodem 
}:
```
