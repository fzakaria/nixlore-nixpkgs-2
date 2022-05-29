From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 18:06:06 +0000
Message-ID: <175128.rc884306052@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884306052
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,130 @@
> [...]
> +     online for your computers brand, model followed by "boot from usb".
> +
> +3.   Press `F12` (or the appropriate key) and select the install drive,
> +     usually called "USB-HDD" or something containing the word "USB", but the
> +     wording may vary. If your computer support BIOS and UEFI boot, choose the
> +     UEFI option. If you choose the incorrect drive, your computer will likely
> +     continue to boot as normal. In that case restart your computer and pick
> +     a different drive in that menu.

```suggestion
     a different drive in the menu.
```
