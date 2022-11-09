From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] skytemple: 1.3.10 -> 1.4.7
Date: Wed, 09 Nov 2022 18:35:51 +0000
Message-ID: <200020.rc1018289109@nixpkgs.nixlore.dev>
In-Reply-To: <200020.rc1016274460@nixpkgs.nixlore.dev>
References: <200020@nixpkgs.nixlore.dev> <200020.rc1016274460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200020#discussion_r1018289109
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/range-typed-integers/default.nix b/pkgs/development/python-modules/range-typed-integers/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, pytestCheckHook }:

Do you recommend me doing this for all of the other packages I added?
