From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: init at 0.3.2
Date: Mon, 14 Nov 2022 12:36:14 +0000
Message-ID: <201135.rc1021473171@nixpkgs.nixlore.dev>
In-Reply-To: <201135.rc1021282868@nixpkgs.nixlore.dev>
References: <201135@nixpkgs.nixlore.dev> <201135.rc1021282868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201135#discussion_r1021473171
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rustic-rs/default.nix b/pkgs/tools/backup/rustic-rs/default.nix
> @@ -0,0 +1,24 @@
> +{lib, fetchFromGitHub, rustPlatform}:

Oh yeah :D I'm used to much to the alejandra style and haven't seen this up here… I remembered the licenses at least :D
