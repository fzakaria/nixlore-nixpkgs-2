From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add webdav-server-rs
Date: Tue, 23 Nov 2021 06:09:54 +0000
Message-ID: <146965.rc754824269@nixpkgs.nixlore.dev>
In-Reply-To: <146965.rc754382603@nixpkgs.nixlore.dev>
References: <146965@nixpkgs.nixlore.dev> <146965.rc754382603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146965#discussion_r754824269
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/webdav-server-rs/default.nix b/pkgs/servers/webdav-server-rs/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, fetchFromGitHub, rustPlatform, libtirpc, pam, rpcsvc-proto }:

Done.
