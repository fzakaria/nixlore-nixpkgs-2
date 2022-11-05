From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.5 -> 251.7
Date: Sat, 05 Nov 2022 13:54:28 +0000
Message-ID: <199618.c1304551015@nixpkgs.nixlore.dev>
In-Reply-To: <199618@nixpkgs.nixlore.dev>
References: <199618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199618#issuecomment-1304551015
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the following tests:

 - nscd
 - systemd-analyze
 - systemd-bpf
 - systemd-networkd
 - systemd-networkd-dhcpserver
 - systemd-networkd-dhcpserver-static-leases
 - systemd-networkd-ipv6-prefix-delegation
 - systemd-networkd-vrf
