From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlopm: init at 0.1.0
Date: Sun, 10 Jul 2022 21:12:05 +0000
Message-ID: <175473.c1179800502@nixpkgs.nixlore.dev>
In-Reply-To: <175473@nixpkgs.nixlore.dev>
References: <175473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175473#issuecomment-1179800502
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can bump this to 0.1.0 now. I've built and tested 0.1.0 on Sway (multi monitor setup), and it seems to work nicely. It's nice to have more generic output power management instead of having to rely on something like `swaymsg` which is obviously not available on other wlroots compositors.
