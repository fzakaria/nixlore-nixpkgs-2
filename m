From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Wed, 15 Feb 2023 00:39:56 +0000
Message-ID: <169693.c1430587958@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1430587958
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly enough the upgrade from 21.05 to 21.11 resulted in a downgrade of the bootloader, so I had to use the same fix as https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1109028051.
