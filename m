From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `console.earlySetup` emits `setfont: KDFONTOP: Function not implemented` on startup
Date: Wed, 24 Aug 2022 09:44:07 +0000
Message-ID: <188072.c1225484293@nixpkgs.nixlore.dev>
In-Reply-To: <188072@nixpkgs.nixlore.dev>
References: <188072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188072#issuecomment-1225484293
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discourse.nixos.org/t/removing-persistent-boot-messages-for-a-silent-boot/14835 seems related, no solution though. This may be related to `systemd-boot` somehow, as all configurations provided inside of this thread have it enabled.
