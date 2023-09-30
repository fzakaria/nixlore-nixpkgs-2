From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 254 breaks boot.initrd.systemd.enable
Date: Sat, 30 Sep 2023 11:35:25 +0000
Message-ID: <258180.c1741746238@nixpkgs.nixlore.dev>
In-Reply-To: <258180@nixpkgs.nixlore.dev>
References: <258180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258180#issuecomment-1741746238
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably fixed by https://github.com/NixOS/nixpkgs/pull/257693 which didn't hit your channel yet. Let's reopen if it doesn't fix it.
