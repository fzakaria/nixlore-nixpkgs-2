From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 15:48:38 +0000
Message-ID: <175128.rc884290914@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884189012@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884189012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884290914
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,127 @@
> [...]
> +pressing a special key, usually `F12`, but sometimes `Esc`
> +or another function key. Refer to the screen or your computer's documentation.
> +
> +3.   Press `F12` (or the appropriate key) and select the install drive,
> +usually "USB-HDD" or something containing the word "USB", but the wording may vary.
> +If your computer support BIOS and UEFI boot, choose the UEFI option.
> +If you choose the incorrect drive, your computer will likely continue to boot
> +as normal. Just restart your computer and pick a different drive in that menu.

yes, it can be very frustrating when you do that for the first time and it does not work as you want
