From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Package.panda3d: init at 1.10.10
Date: Mon, 01 Nov 2021 20:51:29 +0000
Message-ID: <143874.rc740521974@nixpkgs.nixlore.dev>
In-Reply-To: <143874.rc739876679@nixpkgs.nixlore.dev>
References: <143874@nixpkgs.nixlore.dev> <143874.rc739876679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143874#discussion_r740521974
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panda3d/binary-hashes.nix b/pkgs/development/python-modules/panda3d/binary-hashes.nix
> @@ -0,0 +1,19 @@
> +version : builtins.getAttr version {

yeah that's fine
