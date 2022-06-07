From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: builder for '/nix/store/pbwah23n5vhb64bpdb39hb3hpv6v325f-fprintd-tod-1.90.9.drv' failed with exit code 1
Date: Tue, 07 Jun 2022 19:38:26 +0000
Message-ID: <175212.c1149086859@nixpkgs.nixlore.dev>
In-Reply-To: <175212@nixpkgs.nixlore.dev>
References: <175212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175212#issuecomment-1149086859
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we have to upgrade some versions: https://forum.manjaro.org/t/goodix-fingerprint-sensor-53xc-finally-working-again/110690
I'll wait with that for some days (maybe weeks) until my libusb update (https://github.com/NixOS/nixpkgs/pull/176672) percolated through the channels.
