From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Sun, 26 Mar 2023 21:45:30 +0000
Message-ID: <223282.rc1148653263@nixpkgs.nixlore.dev>
In-Reply-To: <223282.rc1148649106@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev> <223282.rc1148649106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#discussion_r1148653263
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/openmp/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/16/openmp/gnu-install-dirs.patch
> @@ -0,0 +1,22 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

Because this is a WIP and we are figuring out which patch requires upgrade or not.
