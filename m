From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreen-ng: 3.0.8 -> 3.1.0
Date: Fri, 25 Mar 2022 22:15:00 +0000
Message-ID: <165785.rc835644855@nixpkgs.nixlore.dev>
In-Reply-To: <165785.patch.1ad437593c15@nixpkgs.nixlore.dev>
References: <165785@nixpkgs.nixlore.dev> <165785.patch.1ad437593c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165785#discussion_r835644855
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vokoscreen-ng/linux-support-installation-target.patch b/pkgs/applications/video/vokoscreen-ng/linux-support-installation-target.patch
> @@ -1,9 +1,8 @@
> -Seulement dans b: patch.patch

can we fetchpatch the arch patch https://github.com/archlinux/svntogit-community/blob/packages/vokoscreen/trunk/0001-Add-better-integration-for-Linux.patch
