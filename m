From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cross: init at 0.2.1
Date: Thu, 04 Mar 2021 00:59:15 +0000
Message-ID: <115030.rc586929359@nixpkgs.nixlore.dev>
In-Reply-To: <115030@nixpkgs.nixlore.dev>
References: <115030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115030#discussion_r586929359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-cross/docker-Add-Nix-Store-volume-support.patch b/pkgs/development/tools/rust/cargo-cross/docker-Add-Nix-Store-volume-support.patch
> @@ -0,0 +1,42 @@
> +From e86ad2e5a55218395df7eaaf91900e22b809083c Mon Sep 17 00:00:00 2001

Did you upstream this patch? Do you plan to do it? If so we could use fetchpatch instead.
