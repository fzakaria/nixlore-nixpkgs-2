From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: add "aarch64-linux" support
Date: Mon, 01 Aug 2022 08:24:52 +0000
Message-ID: <183260.rc934265456@nixpkgs.nixlore.dev>
In-Reply-To: <183260.patch.f0cb1db5ffc6@nixpkgs.nixlore.dev>
References: <183260@nixpkgs.nixlore.dev> <183260.patch.f0cb1db5ffc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183260#discussion_r934265456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
> @@ -38,7 +41,7 @@ stdenv.mkDerivation rec {
>      homepage =

There should not be a line break here while we are at it.
