From: "JTarasovic" <JTarasovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add dhcpv6Config options
Date: Tue, 15 Aug 2023 20:29:20 +0000
Message-ID: <249386.c1679566002@nixpkgs.nixlore.dev>
In-Reply-To: <249386@nixpkgs.nixlore.dev>
References: <249386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249386#issuecomment-1679566002
X-GitHub-Login: JTarasovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also the relatively new `NetLabel` section but that should probably be a separate PR since it's new whereas these options have already existed for v4.
