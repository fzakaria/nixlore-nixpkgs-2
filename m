From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.relation-algebra: init
Date: Mon, 17 May 2021 06:03:10 +0000
Message-ID: <122362.rc633242203@nixpkgs.nixlore.dev>
In-Reply-To: <122362.rc630189071@nixpkgs.nixlore.dev>
References: <122362@nixpkgs.nixlore.dev> <122362.rc630189071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122362#discussion_r633242203
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/relation-algebra/default.nix b/pkgs/development/coq-modules/relation-algebra/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  owner = "damien-pous";
> +
> +  releaseRev = v: "v${v}";
> +
> +  release."1.7.5".sha256 = "sha256-XdO8agoJmNXPv8Ho+KTlLCB4oRlQsb0w06aM9M16ZBU=";
> +  release."1.7.4".sha256 = "sha256-o+v2CIAa2+9tJ/V8DneDTf4k31KMHycgMBLaQ+A4ufM=";
> +  release."1.7.3".sha256 = "sha256-4feSNfi7h4Yhwn5L+9KP9K1S7HCPvsvaVWwoQSTFvos=";
> +  release."1.7.2".sha256 = "sha256-B5TJayqiCBc86Qis0nNOv5KBcAGorqxjcCPRy8YmyMo=";

Fixed.
