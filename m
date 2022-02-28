From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logrotate: do not enable logrotate.service itself
Date: Mon, 28 Feb 2022 02:42:15 +0000
Message-ID: <161929.c1053818190@nixpkgs.nixlore.dev>
In-Reply-To: <161929@nixpkgs.nixlore.dev>
References: <161929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161929#issuecomment-1053818190
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't do the legwork to check but if nixos-unstable is really blocked on this should it be merged? The channel has been stuck for 6 days and I'd rather not be responsible for too many delayed security fixes... (and that'll perhaps teach me that such defaults changes should go to staging even if it looked harmless, sorry for the trouble that caused :()
