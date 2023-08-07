From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-jena-fuseki: 4.8.0 -> 4.9.0, add a test
Date: Mon, 07 Aug 2023 09:00:37 +0000
Message-ID: <244495.rc1285583858@nixpkgs.nixlore.dev>
In-Reply-To: <244495.rc1285274483@nixpkgs.nixlore.dev>
References: <244495@nixpkgs.nixlore.dev> <244495.rc1285274483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244495#discussion_r1285583858
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/apache-jena/fuseki-test.nix b/pkgs/servers/nosql/apache-jena/fuseki-test.nix
> @@ -0,0 +1,18 @@
> +{ lib, runCommandNoCC, apache-jena-fuseki, curl }:

> Does this need fixing in staging-next or master?

master
