From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: clean up formatting
Date: Sun, 09 Jan 2022 01:06:42 +0000
Message-ID: <154068.c1008204561@nixpkgs.nixlore.dev>
In-Reply-To: <154068@nixpkgs.nixlore.dev>
References: <154068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154068#issuecomment-1008204561
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti This is unrelated to this PR, but thoughts on changing the default state directory to `/var/lib/named` (and using systemd's `StateDirectory`)?
