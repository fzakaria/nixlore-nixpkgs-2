From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oculante: init at 0.6.38
Date: Thu, 05 Jan 2023 19:04:59 +0000
Message-ID: <208393.rc1062801848@nixpkgs.nixlore.dev>
In-Reply-To: <208393.rc1059660489@nixpkgs.nixlore.dev>
References: <208393@nixpkgs.nixlore.dev> <208393.rc1059660489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208393#discussion_r1062801848
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/oculante/default.nix b/pkgs/applications/graphics/oculante/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, netcat
> +, libX11
> +, libXcursor
> +, libXrandr
> +, libXi
> +, libGL
> +, stdenv
> +, libobjc

https://github.com/NixOS/nixpkgs/issues/204303
