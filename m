From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Tue, 31 Jan 2023 16:55:38 +0000
Message-ID: <209304.rc1092226451@nixpkgs.nixlore.dev>
In-Reply-To: <209304.rc1086548630@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev> <209304.rc1086548630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#discussion_r1092226451
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo-migrator/all-migrations.nix b/pkgs/applications/networking/kubo-migrator/all-migrations.nix
> @@ -23,8 +23,9 @@ let
>    };

This looks MUCH more complicated than what I'm doing, for seemingly no gain. Do you agree? Should this PR be merged as-is?
