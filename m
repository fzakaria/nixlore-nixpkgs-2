From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot not installing on unstable
Date: Mon, 02 Jan 2023 07:53:07 +0000
Message-ID: <156121.c1368715391@nixpkgs.nixlore.dev>
In-Reply-To: <156121@nixpkgs.nixlore.dev>
References: <156121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156121#issuecomment-1368715391
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier my issue was that you need `NIXOS_INSTALL_BOOTLOADER` which I wasn't aware of.
