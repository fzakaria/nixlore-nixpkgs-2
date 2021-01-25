From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjpeg_1: drop
Date: Mon, 25 Jan 2021 08:45:41 +0000
Message-ID: <110706.rc563546401@nixpkgs.nixlore.dev>
In-Reply-To: <110706.patch.d846bfaa4d95@nixpkgs.nixlore.dev>
References: <110706@nixpkgs.nixlore.dev> <110706.patch.d846bfaa4d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110706#discussion_r563546401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openjpeg/1.x.nix b/pkgs/development/libraries/openjpeg/1.x.nix
> @@ -1,9 +0,0 @@
> -{ callPackage, ... } @ args:

We could probably also merge 2.X and generic nix now.
