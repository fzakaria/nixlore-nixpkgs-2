From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/create_ap: add module
Date: Thu, 21 Apr 2022 20:18:45 +0000
Message-ID: <168510.c1105717664@nixpkgs.nixlore.dev>
In-Reply-To: <168510@nixpkgs.nixlore.dev>
References: <168510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168510#issuecomment-1105717664
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This script also uses hostapd as a dependency. I guess it is even simpler than using hostapd directly since it also setups dhcp and routing
