From: "tyler274" <tyler274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: wire up new memtest efi binary into bootloaders
Date: Sat, 28 Jan 2023 16:43:59 +0000
Message-ID: <199663.c1407437292@nixpkgs.nixlore.dev>
In-Reply-To: <199663@nixpkgs.nixlore.dev>
References: <199663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199663#issuecomment-1407437292
X-GitHub-Login: tyler274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirm its still not working with grub. Can't find the efi partition as documented. But im still figuring out how to integrate the modules mentioned by Lun. and Mwe.

I have an encrypted zfs root, and the boot pool is on zfs as well.
