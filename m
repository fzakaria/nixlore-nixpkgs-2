From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 247.6 -> 248
Date: Wed, 21 Apr 2021 16:31:15 +0000
Message-ID: <119790.rc617705876@nixpkgs.nixlore.dev>
In-Reply-To: <119790.patch.aa1eaeb674fd@nixpkgs.nixlore.dev>
References: <119790@nixpkgs.nixlore.dev> <119790.patch.aa1eaeb674fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119790#discussion_r617705876
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0011-build-don-t-create-statedir-and-don-t-touch-prefixdi.patch b/pkgs/os-specific/linux/systemd/0011-build-don-t-create-statedir-and-don-t-touch-prefixdi.patch
> @@ -1,26 +0,0 @@
> -From 293b19c5fdbda1b4ee579a7e8ba12f024a6f34c9 Mon Sep 17 00:00:00 2001

Please add to the commit message why this can be dropped now.
