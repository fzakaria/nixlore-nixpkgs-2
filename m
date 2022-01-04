From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flit: 3.2.0 -> 3.6.0
Date: Tue, 04 Jan 2022 11:41:23 +0000
Message-ID: <153380.rc778017650@nixpkgs.nixlore.dev>
In-Reply-To: <153380.patch.f4d0af8cac92@nixpkgs.nixlore.dev>
References: <153380@nixpkgs.nixlore.dev> <153380.patch.f4d0af8cac92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153380#discussion_r778017650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flit-core/default.nix b/pkgs/development/python-modules/flit-core/default.nix
> @@ -7,7 +7,7 @@

I think we can remove toml here https://github.com/pypa/flit/blob/main/doc/history.rst#version-36
