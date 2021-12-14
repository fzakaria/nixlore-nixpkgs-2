From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init python/pass2csv: init at 0.3.2
Date: Tue, 14 Dec 2021 05:50:43 +0000
Message-ID: <148102.rc768335720@nixpkgs.nixlore.dev>
In-Reply-To: <148102.rc766985510@nixpkgs.nixlore.dev>
References: <148102@nixpkgs.nixlore.dev> <148102.rc766985510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148102#discussion_r768335720
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pass2csv/default.nix b/pkgs/development/python-modules/pass2csv/default.nix
> @@ -0,0 +1,22 @@
> +{ buildPythonApplication, fetchFromGitHub, python-gnupg, lib}:
> +
> +buildPythonApplication rec {

my bad i forgot to update the pr title
