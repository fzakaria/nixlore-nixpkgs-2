From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Tue, 07 Feb 2023 23:21:25 +0000
Message-ID: <209733.rc1099399573@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1098995187@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1098995187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1099399573
X-GitHub-Login: winterqt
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

It literally just had a meeting today -- there is momentum.
