From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: add networking.interfaces.<name>.ipv[46].routes.type
Date: Thu, 02 Jun 2022 17:45:15 +0000
Message-ID: <175743.c1145134785@nixpkgs.nixlore.dev>
In-Reply-To: <175743@nixpkgs.nixlore.dev>
References: <175743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175743#issuecomment-1145134785
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh.  It doesn't fail consistently.  Do you have the rest of the log by any chance?  I wonder if systemd logged an error when it tried to setup the route.
