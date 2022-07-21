From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use vde switch in hubmode by default
Date: Thu, 21 Jul 2022 15:00:02 +0000
Message-ID: <182324.c1191592607@nixpkgs.nixlore.dev>
In-Reply-To: <182324@nixpkgs.nixlore.dev>
References: <182324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182324#issuecomment-1191592607
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test networking.networkd.macvlan networking.networkd.routes networking.networkd.static networking.networkd.dhcpSimple networking.networkd.sit env switchTest predictable-interface-names.predictable networking.networkd.bridge networking.networkd.privacy systemd-networkd-ipv6-prefix-delegation networking.networkd.link networking.scripted.privacy
