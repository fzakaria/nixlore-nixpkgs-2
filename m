From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nttcp: init at 1.47
Date: Thu, 29 Jul 2021 12:29:01 +0000
Message-ID: <131424.rc679104525@nixpkgs.nixlore.dev>
In-Reply-To: <131424.rc679091075@nixpkgs.nixlore.dev>
References: <131424@nixpkgs.nixlore.dev> <131424.rc679091075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131424#discussion_r679104525
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nttcp/default.nix b/pkgs/tools/networking/nttcp/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchurl, ... }:

Apologies. I will make sure to remove it from all future commits
