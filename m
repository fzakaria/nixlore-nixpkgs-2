From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Mon, 11 Oct 2021 20:17:24 +0000
Message-ID: <100057.rc726543902@nixpkgs.nixlore.dev>
In-Reply-To: <100057.rc726505205@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.rc726505205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r726543902
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -18,6 +18,9 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - Activation scripts can now opt int to be run when running `nixos-rebuild dry-activate` and detect the dry activation by reading `$NIXOS_ACTION`.
>    This allows activation scripts to output what they would change if the activation was really run.
> +
> +- KDE Plasma now finally works on Wayland.

Fixed
