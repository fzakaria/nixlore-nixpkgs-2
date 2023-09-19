From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ipykernel: 6.25.2 -> 6.27.1
Date: Tue, 19 Sep 2023 10:03:13 +0000
Message-ID: <254751.rc1329882766@nixpkgs.nixlore.dev>
In-Reply-To: <254751.rc1323142677@nixpkgs.nixlore.dev>
References: <254751@nixpkgs.nixlore.dev> <254751.rc1323142677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254751#discussion_r1329882766
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/tests.nix b/pkgs/development/python-modules/ipykernel/tests.nix
> @@ -23,7 +25,10 @@ buildPythonPackage {
>      ipykernel
>      ipyparallel
>      nose

Maybe we should just ignore those tests...
