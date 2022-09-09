From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Fri, 09 Sep 2022 16:18:24 +0000
Message-ID: <187639.c1242181310@nixpkgs.nixlore.dev>
In-Reply-To: <187639@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639#issuecomment-1242181310
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danielfullmer it seems like `systemd-boot.update` test is broken on master, as part of a systemd update of how they behave I imagine.
