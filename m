From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.openwrt-luci-rpc: 1.1.11 -> 1.1.12
Date: Wed, 14 Sep 2022 14:16:00 +0000
Message-ID: <191001.c1246832062@nixpkgs.nixlore.dev>
In-Reply-To: <191001@nixpkgs.nixlore.dev>
References: <191001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191001#issuecomment-1246832062
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fbradyirl/openwrt-luci-rpc/compare/v1.1.11...v1.1.12 looks innocent enough, just some special casing for legacy versions into a different code path and whether something is a legacy version is autodetected.
