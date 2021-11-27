From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --install-bootloader does not reinstall the bootloader
Date: Sat, 27 Nov 2021 10:20:26 +0000
Message-ID: <144007.c980536359@nixpkgs.nixlore.dev>
In-Reply-To: <144007@nixpkgs.nixlore.dev>
References: <144007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144007#issuecomment-980536359
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anund in 73369f8d0864854d1acfa7f1e6217f7d6b6e3fa1, I see:

https://github.com/NixOS/nixpkgs/blob/73369f8d0864854d1acfa7f1e6217f7d6b6e3fa1/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L131-L133

And at the top of the file:

https://github.com/NixOS/nixpkgs/blob/73369f8d0864854d1acfa7f1e6217f7d6b6e3fa1/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L33-L34

So to what version of the file did you mean to apply that patch?
