From: "lambdafu" <lambdafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Wed, 07 Jul 2021 13:55:41 +0000
Message-ID: <124902.c875625644@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-875625644
X-GitHub-Login: lambdafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernelPatches by S-NA worked for me when I encountered this issue.
