From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persepolis: add setuptools to propagatedBuildInputs
Date: Sat, 27 Jun 2020 03:24:15 +0000
Message-ID: <91639.rc446478057@nixpkgs.nixlore.dev>
In-Reply-To: <91639.patch.b2068d36973e@nixpkgs.nixlore.dev>
References: <91639@nixpkgs.nixlore.dev> <91639.patch.b2068d36973e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91639#discussion_r446478057
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
> @@ -8,6 +8,7 @@
>  , setproctitle
>  , sound-theme-freedesktop
>  , youtube-dl
> +, setuptools

Let's keep these sorted.
