From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.17.4 -> 0.18.0
Date: Sun, 21 Jun 2020 12:37:05 +0000
Message-ID: <91189.rc443215536@nixpkgs.nixlore.dev>
In-Reply-To: <91189.patch.f0e519fa1ff4@nixpkgs.nixlore.dev>
References: <91189@nixpkgs.nixlore.dev> <91189.patch.f0e519fa1ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91189#discussion_r443215536
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -125,6 +130,7 @@ buildPythonApplication rec {
>      homepage = "https://github.com/kovidgoyal/kitty";
>      description = "A modern, hackable, featureful, OpenGL based terminal emulator";
>      license = licenses.gpl3;
> +    changelog = "https://sw.kovidgoyal.net/kitty/changelog.html";

didn't know about this meta entry: cool !!
