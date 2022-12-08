From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypiWirelessFirmware: symlinks for Zero 2W
Date: Thu, 08 Dec 2022 16:39:11 +0000
Message-ID: <205143.r1210399857@nixpkgs.nixlore.dev>
In-Reply-To: <205143@nixpkgs.nixlore.dev>
References: <205143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205143#pullrequestreview-1210399857
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks like the latest upstream version [already has the symlinks](https://github.com/RPi-Distro/firmware-nonfree/blob/bullseye/debian/config/brcm80211/brcm/brcmfmac43436-sdio.raspberrypi%2Cmodel-zero-2-w.bin), so can we just update it?

Also, why is there a bunch of whitespace followed by a pipe at the end of each line?
