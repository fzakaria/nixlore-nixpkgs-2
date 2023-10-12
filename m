From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: refactor derivation
Date: Thu, 12 Oct 2023 15:55:54 +0000
Message-ID: <259479.rc1357039768@nixpkgs.nixlore.dev>
In-Reply-To: <259479.patch.f2938bf6ae5a@nixpkgs.nixlore.dev>
References: <259479@nixpkgs.nixlore.dev> <259479.patch.f2938bf6ae5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259479#discussion_r1357039768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/001-skip-test-18term-builder-on-macos.patch b/pkgs/development/libraries/libtickit/001-skip-test-18term-builder-on-macos.patch
> @@ -1,27 +1,15 @@
> -From 6179359c0b9247ae981b8b2a2897eabc921147fd Mon Sep 17 00:00:00 2001

The header makes this a complete patch, otherwise it is just a diff. If we have it already we might as well keep it.
