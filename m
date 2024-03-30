From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Sat, 30 Mar 2024 10:14:43 +0000
Message-ID: <256946.rc1545266037@nixpkgs.nixlore.dev>
In-Reply-To: <256946.rc1545110129@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.rc1545110129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1545266037
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
> @@ -0,0 +1,104 @@
> +{
> +  lib,

Use comma-arg style, see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax
