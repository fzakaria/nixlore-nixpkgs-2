From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: Properly disable zfs by default
Date: Thu, 21 Jan 2021 15:34:23 +0000
Message-ID: <99386.c764726362@nixpkgs.nixlore.dev>
In-Reply-To: <99386@nixpkgs.nixlore.dev>
References: <99386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99386#issuecomment-764726362
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. I think it should be `$ nix-build tests/installer.nix -A zfsroot`
