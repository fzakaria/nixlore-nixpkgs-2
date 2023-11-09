From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-cling: init at 0.15.3
Date: Thu, 09 Nov 2023 00:32:44 +0000
Message-ID: <244777.rc1387344120@nixpkgs.nixlore.dev>
In-Reply-To: <244777.rc1381236764@nixpkgs.nixlore.dev>
References: <244777@nixpkgs.nixlore.dev> <244777.rc1381236764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244777#discussion_r1387344120
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
> @@ -0,0 +1,73 @@
> [...]
> +, cmake
> +, fetchFromGitHub
> +, gcc
> +, git
> +
> +, clangStdenv
> +, llvmPackages_9
> +

Done
