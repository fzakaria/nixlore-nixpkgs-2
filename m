From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Sat, 24 Oct 2020 07:02:05 +0000
Message-ID: <101533.rc511330130@nixpkgs.nixlore.dev>
In-Reply-To: <101533.patch.0fcd1f63d529@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev> <101533.patch.0fcd1f63d529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#discussion_r511330130
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -0,0 +1,69 @@
> +{ lib
> +, fetchFromGitHub
> +, substituteAll

This can be removed
```suggestion
```
