From: "8-bit-fox" <8-bit-fox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: init at 0.3.0
Date: Wed, 31 May 2023 22:41:24 +0000
Message-ID: <234428.rc1212387963@nixpkgs.nixlore.dev>
In-Reply-To: <234428.rc1212301224@nixpkgs.nixlore.dev>
References: <234428@nixpkgs.nixlore.dev> <234428.rc1212301224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234428#discussion_r1212387963
X-GitHub-Login: 8-bit-fox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/please-cli/default.nix b/pkgs/applications/misc/please-cli/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, jq
> +, makeWrapper
> +, please-cli
> +, stdenv
> +, testers
> +}:
> +
> +stdenv.mkDerivation rec {

Thank you for the links!
