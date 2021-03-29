From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.21.1 -> 5.21.3
Date: Mon, 29 Mar 2021 21:47:12 +0000
Message-ID: <117921.rc603635413@nixpkgs.nixlore.dev>
In-Reply-To: <117921.rc603085224@nixpkgs.nixlore.dev>
References: <117921@nixpkgs.nixlore.dev> <117921.rc603085224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117921#discussion_r603635413
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
> @@ -1,422 +1,422 @@
>  # DO NOT EDIT! This file is generated automatically.
> -# Command: ./maintainers/scripts/fetch-kde-qt.sh pkgs/desktops/plasma-5/
> +# Command: ./maintainers/scripts/fetch-kde-qt.sh pkgs/desktops/plasma-5

It does; the script doesn't really do any normalization of the directory name.
