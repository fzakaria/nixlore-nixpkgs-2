From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Thu, 14 Oct 2021 20:16:29 +0000
Message-ID: <141451.rc729309850@nixpkgs.nixlore.dev>
In-Reply-To: <141451.patch.b411f7e49fc4@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev> <141451.patch.b411f7e49fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#discussion_r729309850
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/sandbox-shell.nix b/pkgs/os-specific/linux/busybox/sandbox-shell.nix
> @@ -1,4 +1,4 @@
> -{ busybox}:
> +{ busybox }:

Thanks :)
