From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Fri, 09 Sep 2022 17:06:23 +0000
Message-ID: <187639.c1242233807@nixpkgs.nixlore.dev>
In-Reply-To: <187639@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639#issuecomment-1242233807
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it fails on master too, I think these are systemd breaking changes.

Le ven. 9 sept. 2022 à 19:01, Robert Hensing ***@***.***> a
écrit :

> Looks like systemd-boot.update fails, apart from whatever is wrong on
> aarch64
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/187639#issuecomment-1242228437>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRDIQCB2ID4UXTD3TJDV5NUNDANCNFSM57DY35KA>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
