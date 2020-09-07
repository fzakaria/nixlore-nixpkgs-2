From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Loading the i915 module hangs the linuxPackages_5_7.kernel on Haswell era hardware
Date: Mon, 07 Sep 2020 11:59:30 +0000
Message-ID: <97167.c688278908@nixpkgs.nixlore.dev>
In-Reply-To: <97167@nixpkgs.nixlore.dev>
References: <97167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97167#issuecomment-688278908
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related reports elsewhere:

https://bbs.archlinux.org/viewtopic.php?id=258530
https://bbs.archlinux.org/viewtopic.php?id=256520

Seems like another requirement might be booting into kernel with an EFI framebuffer.
