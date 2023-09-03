From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.auditok: init at 0.1.5
Date: Sun, 03 Sep 2023 08:53:48 +0000
Message-ID: <252715.rc1314184824@nixpkgs.nixlore.dev>
In-Reply-To: <252715.patch.eff3e2b8637f@nixpkgs.nixlore.dev>
References: <252715@nixpkgs.nixlore.dev> <252715.patch.eff3e2b8637f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252715#discussion_r1314184824
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/auditok/default.nix b/pkgs/development/python-modules/auditok/default.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, buildPythonPackage
> +, pythonOlder

Usually, the inputs are sorted alphabetically.
