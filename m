From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boot.initrd.network.tailscale.enable
Date: Mon, 02 Oct 2023 15:57:53 +0000
Message-ID: <204249.c1743286318@nixpkgs.nixlore.dev>
In-Reply-To: <204249@nixpkgs.nixlore.dev>
References: <204249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204249#issuecomment-1743286318
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I'd like to use Tailscale to run `cryptsetup-askpass` via SSH during boot, so I am wondering whether you are planning to continue working on this. Can I help you?

More pointers for the curious:
 - https://gist.github.com/antifuchs/e30d58a64988907f282c82231dde2cbc
 - https://tavianator.com/2022/remote_reboots.html#tailscale
 - https://github.com/mabels/initramfs-tools-tailscale
