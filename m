From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbacktrace: Add support for NIX_DEBUG_INFO_DIRS
Date: Wed, 08 Mar 2023 13:04:53 +0000
Message-ID: <207611.rc1129399468@nixpkgs.nixlore.dev>
In-Reply-To: <207611.patch.1e0384829d14@nixpkgs.nixlore.dev>
References: <207611@nixpkgs.nixlore.dev> <207611.patch.1e0384829d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207611#discussion_r1129399468
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbacktrace/0004-libbacktrace-Support-NIX_DEBUG_INFO_DIRS-environment.patch b/pkgs/development/libraries/libbacktrace/0004-libbacktrace-Support-NIX_DEBUG_INFO_DIRS-environment.patch
> @@ -0,0 +1,42 @@
> +From a3b7510e4c9e7201a4301f2a45d8569b06354607 Mon Sep 17 00:00:00 2001

I haven't seen many patches in nixpkgs that include email metadata, but maybe someone else would like to weigh in on whether this is okay style or not.  I don't really see the harm in it.
