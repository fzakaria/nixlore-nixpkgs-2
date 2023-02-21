From: "cbrewster" <cbrewster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsc: init at 2.7.6
Date: Tue, 21 Feb 2023 02:51:55 +0000
Message-ID: <217235.rc1112482909@nixpkgs.nixlore.dev>
In-Reply-To: <217235.rc1112312955@nixpkgs.nixlore.dev>
References: <217235@nixpkgs.nixlore.dev> <217235.rc1112312955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217235#discussion_r1112482909
X-GitHub-Login: cbrewster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nsc/default.nix b/pkgs/tools/system/nsc/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, buildGoModule

:+1: might try to get it working on Darwin later, but this sounds good for now!
