From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: install udev rules for HID controllers
Date: Sat, 11 Jul 2020 03:10:36 +0000
Message-ID: <92854.c656976151@nixpkgs.nixlore.dev>
In-Reply-To: <92854@nixpkgs.nixlore.dev>
References: <92854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92854#issuecomment-656976151
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve added a comment, changed the location and added an `optionalString` to patch this only for Linux. However, what has to be done upstream is not really clear for me—I’ve never written a SConscript—, so I’m not able to do a quick PR nor write a useful issue. If you have some time, can you please do it as it seems to be clear for you?
