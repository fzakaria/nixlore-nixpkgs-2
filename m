From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd unit doesn't report IP traffic
Date: Thu, 19 Nov 2020 09:57:51 +0000
Message-ID: <104070.c730260622@nixpkgs.nixlore.dev>
In-Reply-To: <104070@nixpkgs.nixlore.dev>
References: <104070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104070#issuecomment-730260622
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just for completeness sake. I assume you did set `IPAccounting=yes` on the respective unit or set `DefaultIPAccounting=yes` in `systemd.conf`?

No I did not but @flokli assured me it should be the default on our systems.
