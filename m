From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [pkgs.linux_rpi4] Out-of-date & cannot build.
Date: Sat, 18 Dec 2021 01:37:46 +0000
Message-ID: <141470.c997120014@nixpkgs.nixlore.dev>
In-Reply-To: <141470@nixpkgs.nixlore.dev>
References: <141470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141470#issuecomment-997120014
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also use option `boot.initrd.availableKernelModules = lib.mkForce [ ];` to make this.
