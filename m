From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.tempAddresses = "disabled" and networking.networkmanager
Date: Sat, 25 Sep 2021 12:58:17 +0000
Message-ID: <139306.c927117730@nixpkgs.nixlore.dev>
In-Reply-To: <139306@nixpkgs.nixlore.dev>
References: <139306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139306#issuecomment-927117730
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, also needs libreelec-dvb-firmware from master but then it works.
Ip adresses are preserved over a reboot, too. So I think it does what it should and NetworkManager now respects the dbus (or however to call it) settting!

Thanks for the quick reaction!
