From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Installer tests for systemd stage 1
Date: Mon, 25 Apr 2022 22:10:07 +0000
Message-ID: <169113.rc858065576@nixpkgs.nixlore.dev>
In-Reply-To: <169113.patch.9ee5d61a16c1@nixpkgs.nixlore.dev>
References: <169113@nixpkgs.nixlore.dev> <169113.patch.9ee5d61a16c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169113#discussion_r858065576
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer-systemd-stage-1.nix b/nixos/tests/installer-systemd-stage-1.nix
> @@ -0,0 +1,33 @@
> [...]
> +    simpleProvided
> +    simpleSpecialised
> +    simpleUefiGrub
> +    simpleUefiGrubSpecialisation
> +    simpleUefiSystemdBoot
> +    # swraid
> +    # zfsroot
> +    ;

https://github.com/NixOS/nixpkgs/projects/51#card-81106305
