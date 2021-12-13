From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New hook: sphinxHook to build documentation into different formats/outputs
Date: Mon, 13 Dec 2021 12:54:29 +0000
Message-ID: <136100.rc767731449@nixpkgs.nixlore.dev>
In-Reply-To: <136100.rc767587147@nixpkgs.nixlore.dev>
References: <136100@nixpkgs.nixlore.dev> <136100.rc767587147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136100#discussion_r767731449
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/sphinx-hook.nix b/pkgs/development/interpreters/python/sphinx-hook.nix
> @@ -0,0 +1,6 @@
> +{ makeSetupHook, python, findutils, sphinx }:

Fixed.
