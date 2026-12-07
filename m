From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages are still built against zfsStable when boot.zfs.enableUnstable
Date: Mon, 07 Dec 2026 22:19:38 +0000
Message-ID: <109031.c7497935316@nixpkgs.nixlore.dev>
In-Reply-To: <109031@nixpkgs.nixlore.dev>
References: <109031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109031#issuecomment-7497935316
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening: my close comment was wrong. It addressed the kernel module, which does follow boot.zfs.package, but this issue is
  about userspace packages built against zfs.  Sorry for the noise.
