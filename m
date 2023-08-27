From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.pure: 4.1.1 -> 4.7.0
Date: Sun, 27 Aug 2023 20:30:42 +0000
Message-ID: <251847.rc1306718886@nixpkgs.nixlore.dev>
In-Reply-To: <251847.patch.07075b3ff92c@nixpkgs.nixlore.dev>
References: <251847@nixpkgs.nixlore.dev> <251847.patch.07075b3ff92c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251847#discussion_r1306718886
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
> @@ -2,13 +2,13 @@
>  
>  buildFishPlugin rec {
>    pname = "pure";
> -  version = "4.1.1";

PR title and commit message should be `4.1.1` instead of `4.11`.
