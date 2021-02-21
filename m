From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.autobahn: 20.12.3 -> 21.3.1
Date: Sun, 21 Feb 2021 18:56:35 +0000
Message-ID: <112318.rc579849396@nixpkgs.nixlore.dev>
In-Reply-To: <112318.rc571684746@nixpkgs.nixlore.dev>
References: <112318@nixpkgs.nixlore.dev> <112318.rc571684746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112318#discussion_r579849396
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -24,11 +37,12 @@ buildPythonPackage rec {
>    # Tests do no seem to be compatible yet with pytest 5.1
>    # https://github.com/crossbario/autobahn-python/issues/1235

Partially at least they do.
