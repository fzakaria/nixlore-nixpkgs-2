From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgda: remove gcc6 override
Date: Wed, 05 Jan 2022 12:21:03 +0000
Message-ID: <153591.rc778776536@nixpkgs.nixlore.dev>
In-Reply-To: <153591.patch.bc2d6de6463d@nixpkgs.nixlore.dev>
References: <153591@nixpkgs.nixlore.dev> <153591.patch.bc2d6de6463d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153591#discussion_r778776536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgda/default.nix b/pkgs/development/libraries/libgda/default.nix
> @@ -12,7 +12,6 @@
>  , vala
>  , libgee
>  , overrideCC

This can be dropped as well. Otherwise :+1: once ofborg passes.
