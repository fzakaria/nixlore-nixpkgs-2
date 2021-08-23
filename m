From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.torch:_0.12_=E2=86=92_0.13?=
Date: Mon, 23 Aug 2021 04:21:43 +0000
Message-ID: <135346.rc693642289@nixpkgs.nixlore.dev>
In-Reply-To: <135346.patch.dd55b935fd67@nixpkgs.nixlore.dev>
References: <135346@nixpkgs.nixlore.dev> <135346.patch.dd55b935fd67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135346#discussion_r693642289
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/torch/default.nix b/pkgs/development/ocaml-modules/torch/default.nix
> @@ -56,6 +56,5 @@ buildDunePackage rec {
>      description = "Ocaml bindings to Pytorch";
>      maintainers = [ maintainers.bcdarwin ];
>      license = licenses.asl20;
> -    broken = true;

:tada:
