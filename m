From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.185 -> 0.186
Date: Sun, 14 Nov 2021 00:09:48 +0000
Message-ID: <145782.rc748779713@nixpkgs.nixlore.dev>
In-Reply-To: <145782.rc748774917@nixpkgs.nixlore.dev>
References: <145782@nixpkgs.nixlore.dev> <145782.rc748774917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145782#discussion_r748779713
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/gcc-12-warning-p2.patch b/pkgs/development/tools/misc/elfutils/gcc-12-warning-p2.patch
> @@ -0,0 +1,27 @@
> +From 47b0ebe9033daa7ac9c732b25c85520b97f9635a Mon Sep 17 00:00:00 2001

Oh, great catch! I kept those locally before 0.186 release. Dropped unused patches.
