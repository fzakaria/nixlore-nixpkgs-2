From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Fri, 16 Jun 2023 08:39:56 +0000
Message-ID: <237824.rc1231962258@nixpkgs.nixlore.dev>
In-Reply-To: <237824.rc1231558080@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.rc1231558080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231962258
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/guacamole-server/default.nix b/pkgs/servers/guacamole-server/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    libvorbis
> +    libwebp
> +    libwebsockets
> +    makeBinaryWrapper
> +    openssl
> +    pango
> +    perl
> +    pkg-config

That's something I still struggle with, a little help is very welcome.
