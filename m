From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Wed, 27 Apr 2022 09:57:47 +0000
Message-ID: <166858.rc859608514@nixpkgs.nixlore.dev>
In-Reply-To: <166858.patch.4c3c1b7bfa92@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev> <166858.patch.4c3c1b7bfa92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r859608514
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1048,6 +1048,12 @@
>      githubId = 453170;
>      name = "Alastair Pharo";
>    };
> +  astralbijection = {

Welcome!

It's custom to have the addition to the `maintainer-list.nix` in a separate commit (https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers).

Apologies for only commenting on such a trivial thing and not on the 'meat' of this PR, I'm afraid I don't feel qualified to judge the other changes...
