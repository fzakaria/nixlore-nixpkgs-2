From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pounce: 2.1p1 -> 2.3
Date: Wed, 24 Mar 2021 18:08:09 +0000
Message-ID: <117487.rc600736326@nixpkgs.nixlore.dev>
In-Reply-To: <117487.patch.ec3d91d775f3@nixpkgs.nixlore.dev>
References: <117487@nixpkgs.nixlore.dev> <117487.patch.ec3d91d775f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117487#discussion_r600736326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pounce/default.nix b/pkgs/servers/pounce/default.nix
> @@ -2,11 +2,11 @@

Please remove fetchpatch from inputs.
