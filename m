From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.0.0_=E2=86=92_4.0.1?=
Date: Thu, 02 Jun 2022 11:07:53 +0000
Message-ID: <175494.rc887832970@nixpkgs.nixlore.dev>
In-Reply-To: <175494.rc887786613@nixpkgs.nixlore.dev>
References: <175494@nixpkgs.nixlore.dev> <175494.rc887786613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175494#discussion_r887832970
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -44,5 +42,6 @@ ocamlPackages.buildDunePackage rec {
>      homepage = "https://soupault.app/";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ toastal ];
> +    changelog = "https://codeberg.org/PataphysicalSociety/soupault/src/branch/main/CHANGELOG.md";

Rebased ordering
