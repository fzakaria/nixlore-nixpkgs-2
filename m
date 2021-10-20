From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce: 21.2.0 -> 21.3.0
Date: Wed, 20 Oct 2021 11:24:00 +0000
Message-ID: <142243.rc732674307@nixpkgs.nixlore.dev>
In-Reply-To: <142243.patch.96ca82905e95@nixpkgs.nixlore.dev>
References: <142243@nixpkgs.nixlore.dev> <142243.patch.96ca82905e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142243#discussion_r732674307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/version b/pkgs/development/compilers/graalvm/community-edition/version
> @@ -0,0 +1 @@
> +21.3.0

Why do we need this file? We can get the version number via nix.
