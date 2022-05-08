From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DO NOT MERGE] memtest86+: update to 6.0, build EFI executable
Date: Sun, 08 May 2022 21:01:22 +0000
Message-ID: <167680.c1120486328@nixpkgs.nixlore.dev>
In-Reply-To: <167680@nixpkgs.nixlore.dev>
References: <167680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167680#issuecomment-1120486328
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what should we do with the `boot.loader.grub.memtest86` option? currently it uses memtest86-efi, which is nonfree, or memtest86plus on non-efi systems
