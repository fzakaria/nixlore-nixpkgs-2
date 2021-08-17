From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smartdns: rewrite and simplify the systemd service
Date: Tue, 17 Aug 2021 01:21:09 +0000
Message-ID: <134305.c899922634@nixpkgs.nixlore.dev>
In-Reply-To: <134305@nixpkgs.nixlore.dev>
References: <134305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134305#issuecomment-899922634
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other parts look good to me, though, as said, it is unclear whether upstream wants this changes.
Besides that, I am not sure what is the functionality of `/etc/default/smartdns`, and I doubt whether remove it will adversely affect the service.
