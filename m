From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubihsm-connector: init at 3.0.2
Date: Wed, 11 May 2022 23:11:20 +0000
Message-ID: <169682.rc870821620@nixpkgs.nixlore.dev>
In-Reply-To: <169682.rc870820713@nixpkgs.nixlore.dev>
References: <169682@nixpkgs.nixlore.dev> <169682.rc870820713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169682#discussion_r870821620
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-connector/default.nix b/pkgs/tools/security/yubihsm-connector/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, libusb, buildGoModule, fetchFromGitHub, pkg-config }:

Thanks.
