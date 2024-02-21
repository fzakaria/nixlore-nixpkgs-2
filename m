From: "yahi-ko" <yahi-ko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: installer ISO is no longer bootable using ventoy after grub update
Date: Wed, 21 Feb 2024 05:45:07 +0000
Message-ID: <245101.c1955937805@nixpkgs.nixlore.dev>
In-Reply-To: <245101@nixpkgs.nixlore.dev>
References: <245101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245101#issuecomment-1955937805
X-GitHub-Login: yahi-ko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

experiencing this on the plasma version (64bit intel/amd). using the actual installer only results to a (both disabled and enabled secure boot):
 `#init not found# error 39: /ventoy/busybox/sh can't access tty: job control turned off`
