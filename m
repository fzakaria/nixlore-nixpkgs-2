From: "mneiner" <mneiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_doesn=E2=80=99t_boot:_symbol_grub=5Fis=5Fshim=5Flock?= =?utf-8?q?=5Fenabled_not_found?=
Date: Wed, 19 Jul 2023 01:34:03 +0000
Message-ID: <243026.c1641253814@nixpkgs.nixlore.dev>
In-Reply-To: <243026@nixpkgs.nixlore.dev>
References: <243026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-1641253814
X-GitHub-Login: mneiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this exact same issue. Also verified problem to
exist on grub 2:2.12rc1-1.  Had to roll back to grub 2:2.06.r566 to boot system normally.

Asus X200ca Notebook
Arch Linux only , no dual boot
Secure Boot disabled
CSM disabled
Booting UEFI
American Megatrends Bios Ver 208
