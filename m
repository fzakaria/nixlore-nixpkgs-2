From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRockPro64: Fix boot hanging
Date: Sun, 06 Jun 2021 08:36:40 +0000
Message-ID: <125730.c855361795@nixpkgs.nixlore.dev>
In-Reply-To: <125730@nixpkgs.nixlore.dev>
References: <125730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125730#issuecomment-855361795
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my RockPro64 no eMMC is connected and the U-Boot is installed on a SD-card. No USB devices are plugged in.
The boot log is identical to
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=973323#10
