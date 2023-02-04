From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kaufkauflist:_1.0.0_=E2=86=92_2.0.0?=
Date: Sat, 04 Feb 2023 05:20:03 +0000
Message-ID: <214394.rc1096485024@nixpkgs.nixlore.dev>
In-Reply-To: <214394.rc1096472902@nixpkgs.nixlore.dev>
References: <214394@nixpkgs.nixlore.dev> <214394.rc1096472902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214394#discussion_r1096485024
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kaufkauflist/default.nix b/pkgs/applications/misc/kaufkauflist/default.nix
> @@ -15,14 +15,14 @@ let
> [...]
>      owner = "annaaurora";
>      repo = "kaufkauflist";
>      rev = "v${version}";
> -    hash = "sha256-feqk2FUs3lcnIgyPzhsow+xO9u7l9+9eZEk9jxRlpG4=";
> +    hash = "sha256-oXrb6n1oD27bHt/zPWP0REQyCyZXI8BB57pdR/q42gY=";
>    };
>  
>    npmDepsHash = "sha256-lSnGLK7+ac/wEpAxlpkZS/kgr9F+8WK+nRjCzkrPJt0=";

Nope, if the build passes, the dependencies haven't changed.
