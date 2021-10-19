From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Plasma Mobile Gear: 21.05 -> 21.06 -> 21.07 -> 21.08
Date: Tue, 19 Oct 2021 04:15:09 +0000
Message-ID: <130151.rc731479453@nixpkgs.nixlore.dev>
In-Reply-To: <130151.rc730340770@nixpkgs.nixlore.dev>
References: <130151@nixpkgs.nixlore.dev> <130151.rc730340770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130151#discussion_r731479453
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/audiotube.nix b/pkgs/applications/plasma-mobile/audiotube.nix
> @@ -0,0 +1,61 @@
> [...]
> +    kcoreaddons
> +    kcrash
> +    ki18n
> +    kirigami2
> +    qtmultimedia
> +    qtquickcontrols2
> +    python3Packages.pybind11
> +    python3Packages.youtube-dl

Oops, I meant to add the comment to the `pybind11` line.
