From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lagrange:_1.5.2_=E2=86=92_1.6.2?=
Date: Fri, 30 Jul 2021 19:25:34 +0000
Message-ID: <132060.rc680172844@nixpkgs.nixlore.dev>
In-Reply-To: <132060.rc679899030@nixpkgs.nixlore.dev>
References: <132060@nixpkgs.nixlore.dev> <132060.rc679899030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132060#discussion_r680172844
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/lagrange/default.nix b/pkgs/applications/networking/browsers/lagrange/default.nix
> @@ -15,23 +17,28 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "skyjake";
>      repo = "lagrange";
>      rev = "v${version}";
> -    sha256 = "sha256-NjiTjY2YuxUs/Wny7aDqHGw/2ML1fenjHrl089rLXFI=";
> +    sha256 = "sha256-WBG9xmkBdycKR6Eg6ljH0/JK2jxL+37oycvkM3L34wU=";
>      fetchSubmodules = true;
>    };

Imagine he's just suggesting a belt-and-braces approach.
