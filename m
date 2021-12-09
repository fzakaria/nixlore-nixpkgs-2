From: "weewoo22" <weewoo22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Thu, 09 Dec 2021 14:14:35 +0000
Message-ID: <147596.c989891057@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-989891057
X-GitHub-Login: weewoo22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me `waydroid-net.sh` fails to start due to a missing file:
```
dnsmasq: cannot open or create lease file /var/lib/misc/dnsmasq.waydroid0.leases: No such file or directory
Failed to setup waydroid-net.
Failed to setup waydroid-net.
```
