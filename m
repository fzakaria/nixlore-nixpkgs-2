From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-disk-image: introduce `noNixStore` option
Date: Fri, 26 Jun 2026 07:06:56 +0000
Message-ID: <227883.c4807164462@nixpkgs.nixlore.dev>
In-Reply-To: <227883@nixpkgs.nixlore.dev>
References: <227883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227883#issuecomment-4807164462
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I do not maintain make-disk-image anymore and I believe only in repart nowadays.
> 
> I don't know what repart is, but can it fix #240086?

OTOH, I don't think it can except if build-vm-with-bootloader moves to a repart method for assembling the disk image.
