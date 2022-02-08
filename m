From: "malte-christian" <malte-christian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gd: enable AVIF support
Date: Tue, 08 Feb 2022 19:41:08 +0000
Message-ID: <158698.rc801995932@nixpkgs.nixlore.dev>
In-Reply-To: <158698.rc801990343@nixpkgs.nixlore.dev>
References: <158698@nixpkgs.nixlore.dev> <158698.rc801990343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158698#discussion_r801995932
X-GitHub-Login: malte-christian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
> @@ -9,6 +9,7 @@
>  , libwebp ? null
>  , libtiff ? null
>  , libXpm ? null
> +, libavif ? null

Removed all of them.
