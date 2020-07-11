From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add options for hardware watchdog management
Date: Sat, 11 Jul 2020 12:20:28 +0000
Message-ID: <92759.c657055384@nixpkgs.nixlore.dev>
In-Reply-To: <92759@nixpkgs.nixlore.dev>
References: <92759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92759#issuecomment-657055384
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I note the same on my PC Engines apu4d4. I can confirm /dev/watchdog (the default) works but am rather new to the Linux watchdog subsystem and don't understand the meaning of the extra device node either unfortunately.
