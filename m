From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Tue, 25 Apr 2023 01:53:34 +0000
Message-ID: <227560.rc1175935275@nixpkgs.nixlore.dev>
In-Reply-To: <227560.rc1175761827@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev> <227560.rc1175761827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#discussion_r1175935275
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -29,7 +29,7 @@ let
>      "armv7l-linux" "i686-linux" "m68k-linux" "microblaze-linux"
>      "microblazeel-linux" "mipsel-linux" "mips64el-linux" "powerpc64-linux"
>      "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux"
> -    "s390x-linux" "x86_64-linux"
> +    "s390x-linux" "x86_64-linux" "loongarch64-linux"

Got it.
