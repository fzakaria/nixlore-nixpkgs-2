From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Sun, 30 May 2021 14:24:31 +0000
Message-ID: <121601.c851008633@nixpkgs.nixlore.dev>
In-Reply-To: <121601@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#issuecomment-851008633
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code works for me and with the above mentioned minor patch I am able to use it with nrfjprog (see https://github.com/maxhbr/myconfig/blob/f5910d557a22073b59897733e140d76b1a63ee66/flakes/zephyrproject/nRF-Command-Line-Tools/default.nix)  to flash the nrf5340-dk with Zephyr.
