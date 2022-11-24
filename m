From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] loupe: init at unstable-2023-03-14
Date: Thu, 24 Nov 2022 16:46:19 +0000
Message-ID: <202692.rc1031701637@nixpkgs.nixlore.dev>
In-Reply-To: <202692.rc1031679687@nixpkgs.nixlore.dev>
References: <202692@nixpkgs.nixlore.dev> <202692.rc1031679687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202692#discussion_r1031701637
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/loupe/default.nix b/pkgs/applications/graphics/loupe/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    meson
> +    pkg-config
> +    cmake
> +    gtk4
> +    itstool
> +    desktop-file-utils # update-desktop-database
> +    ninja
> +    gnome-builder

yeah I just saw it on the README as part of development & I'm not very familiar with gtk software builds

removed
