From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-your-shell: init at 1.0.1
Date: Fri, 10 Feb 2023 21:22:59 +0000
Message-ID: <215733.rc1103260533@nixpkgs.nixlore.dev>
In-Reply-To: <215733@nixpkgs.nixlore.dev>
References: <215733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215733#discussion_r1103260533
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nix-your-shell/update.sh b/pkgs/shells/nix-your-shell/update.sh
> @@ -0,0 +1,36 @@
> +#!/usr/bin/env nix-shell

This is based on the `rust-analyzer` update script. I checked that it works.
