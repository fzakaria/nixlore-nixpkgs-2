From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs after shutdown/restart
Date: Thu, 24 Aug 2023 20:10:06 +0000
Message-ID: <249388.c1692340755@nixpkgs.nixlore.dev>
In-Reply-To: <249388@nixpkgs.nixlore.dev>
References: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388#issuecomment-1692340755
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `hardware.cpu.intel.updateMicrocode` and `hardware.enableRedistributableFirmware` enabled. I should also mention that I run ZFS on root, which is why my kernel version is held back to `6.1.44`. @marvin-bitterlich Are you also running ZFS by chance?
