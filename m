From: "Leonetienne" <Leonetienne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx fails during "nixos-rebuild switch"
Date: Thu, 21 Sep 2023 23:09:10 +0000
Message-ID: <150050.c1730470036@nixpkgs.nixlore.dev>
In-Reply-To: <150050@nixpkgs.nixlore.dev>
References: <150050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150050#issuecomment-1730470036
X-GitHub-Login: Leonetienne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also running into this after following https://nixos.wiki/wiki/Nginx. `/run/systemd/unit-root` exists, but is empty. Reboot does nothing.
