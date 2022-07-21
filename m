From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use vde switch in hubmode by default
Date: Thu, 21 Jul 2022 11:59:30 +0000
Message-ID: <182324.c1191396858@nixpkgs.nixlore.dev>
In-Reply-To: <182324@nixpkgs.nixlore.dev>
References: <182324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182324#issuecomment-1191396858
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test nat.firewall-conntrack networking.scripted.sit networking.networkd.virtual networking.scripted.dhcpSimple firewall firefox networking.scripted.macvlan proxy networking.scripted.static networking.scripted.routes networking.networkd.vlan  networking.networkd.dhcpOneIf networking.networkd.macvlan networking.networkd.routes
