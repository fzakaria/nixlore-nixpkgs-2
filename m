From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_latest: 5.15.12 -> 5.16
Date: Tue, 11 Jan 2022 18:08:25 +0000
Message-ID: <154237.c1010227418@nixpkgs.nixlore.dev>
In-Reply-To: <154237@nixpkgs.nixlore.dev>
References: <154237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154237#issuecomment-1010227418
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor note:
```
in job ‘nixos.iso_minimal_new_kernel.x86_64-linux’:
error: Package ‘zfs-kernel-2.1.2-5.16’ in /nix/store/1hdyp90ilq8gksc56dryg991kq3pc9bb-source/pkgs/os-specific/linux/zfs/default.nix:195 is marked as broken, refusing to evaluate.
```
