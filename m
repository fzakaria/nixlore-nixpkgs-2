From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ledger-live-desktop] Changing TTY required before USB being detected
Date: Sun, 23 Jan 2022 23:25:13 +0000
Message-ID: <156211.c1019590814@nixpkgs.nixlore.dev>
In-Reply-To: <156211@nixpkgs.nixlore.dev>
References: <156211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156211#issuecomment-1019590814
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't need udev rules manually, they're included with `hardware.ledger.enable`. Do you have that turned on?
