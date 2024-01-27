From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ianny: init at 1.0.0beta.1
Date: Sat, 27 Jan 2024 13:03:25 +0000
Message-ID: <256173.rc1468461292@nixpkgs.nixlore.dev>
In-Reply-To: <256173.rc1468449945@nixpkgs.nixlore.dev>
References: <256173@nixpkgs.nixlore.dev> <256173.rc1468449945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256173#discussion_r1468461292
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/ianny/package.nix b/pkgs/by-name/ia/ianny/package.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, stdenv

Why did you marked this as resolved?
