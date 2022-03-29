From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpd6: Use fixed-address6 for dhcpd6 address reservations
Date: Tue, 29 Mar 2022 18:20:16 +0000
Message-ID: <166189.c1082225558@nixpkgs.nixlore.dev>
In-Reply-To: <166189@nixpkgs.nixlore.dev>
References: <166189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166189#issuecomment-1082225558
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test networking.scripted.dhcpSimple systemd-networkd-dhcpserver-static-leases systemd-networkd-ipv6-prefix-delegation
