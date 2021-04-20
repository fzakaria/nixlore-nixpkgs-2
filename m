From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teck-programmer: init at 1.1.1
Date: Tue, 20 Apr 2021 18:07:34 +0000
Message-ID: <118228.rc616924745@nixpkgs.nixlore.dev>
In-Reply-To: <118228.rc616377546@nixpkgs.nixlore.dev>
References: <118228@nixpkgs.nixlore.dev> <118228.rc616377546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118228#discussion_r616924745
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/teck-udev-rules/default.nix b/pkgs/os-specific/linux/teck-udev-rules/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, teck-programmer }:
> +

There were three blank lines in this file. One is sufficient.
