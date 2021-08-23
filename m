From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossutil: init at 1.7.6
Date: Mon, 23 Aug 2021 15:26:44 +0000
Message-ID: <133413.rc694076138@nixpkgs.nixlore.dev>
In-Reply-To: <133413.rc693268768@nixpkgs.nixlore.dev>
References: <133413@nixpkgs.nixlore.dev> <133413.rc693268768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133413#discussion_r694076138
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ossutil/default.nix b/pkgs/tools/admin/ossutil/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildGoModule, fetchFromGitHub, fetchpatch }:
> +buildGoModule rec {

updated and pushed!
