From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.32.1 -> 1.34.3
Date: Mon, 05 Jun 2023 08:58:39 +0000
Message-ID: <235914.rc1217754065@nixpkgs.nixlore.dev>
In-Reply-To: <235914.rc1217156221@nixpkgs.nixlore.dev>
References: <235914@nixpkgs.nixlore.dev> <235914.rc1217156221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235914#discussion_r1217754065
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright-test/default.nix b/pkgs/development/web/playwright-test/default.nix
> @@ -2,7 +2,7 @@

is buildNpmPackage the encouraged function then ? I had trouble for some packages where node2nix succeeded (possibly playwright but I dont remember).
