From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waydroid module needs ashmem
Date: Mon, 21 Aug 2023 03:15:39 +0000
Message-ID: <250302.c1685563591@nixpkgs.nixlore.dev>
In-Reply-To: <250302@nixpkgs.nixlore.dev>
References: <250302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250302#issuecomment-1685563591
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If memfd has to do with the config option `CONFIG_MEMFD_CREATE`, then it should work on M1 since it's already enabled.
