From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Wed, 08 Feb 2023 08:43:08 +0000
Message-ID: <209733.rc1099817369@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1098995187@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1098995187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1099817369
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  wrapQtAppsHook,
> +  libusb1,
> +  libyamlcpp,
> +  qtlocation,
> +  qtserialport,
> +  qttools,
> +  qtbase,
> +}:

Since there currently is no specified formatting that has to be used I will leave it with the current formatting.
