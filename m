From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.hydra: 1.1.1 -> 1.2.0, python310Packages.omegaconf: 2.1.1 -> 2.2.2
Date: Wed, 20 Jul 2022 15:46:14 +0000
Message-ID: <181328.rc925770492@nixpkgs.nixlore.dev>
In-Reply-To: <181328@nixpkgs.nixlore.dev>
References: <181328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181328#discussion_r925770492
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/antlr4_9-python3-runtime/default.nix b/pkgs/development/python-modules/antlr4_9-python3-runtime/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, isPy3k, python

[Totally nitpicking here, but the single linebreak here looks a bit weird.]
