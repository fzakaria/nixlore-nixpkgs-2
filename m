From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: Explain how `device`/`devices`/"nodev" interact with `mirroredBoots` and which to use when
Date: Wed, 22 Mar 2023 08:15:05 +0000
Message-ID: <104641.c1479083016@nixpkgs.nixlore.dev>
In-Reply-To: <104641@nixpkgs.nixlore.dev>
References: <104641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104641#issuecomment-1479083016
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use this [Root on ZFS guide](https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html), it installs both GPT-BIOS and GPT-EFI with GRUB by default.
