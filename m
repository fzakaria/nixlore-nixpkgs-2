From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.grub.forcei686 fails when used in a flake
Date: Wed, 10 Mar 2021 05:09:23 +0000
Message-ID: <113581.c794890690@nixpkgs.nixlore.dev>
In-Reply-To: <113581@nixpkgs.nixlore.dev>
References: <113581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113581#issuecomment-794890690
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh ok.. 
as I understand it, the purpose of the grub.forcei686 option is to install an i686 grub on an aarch64 system. Without the flake, the rest of my system is still aarch64. How can I get the same result with the flake?
