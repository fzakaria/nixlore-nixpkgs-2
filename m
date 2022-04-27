From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tun2socks: init at 2.4.1
Date: Wed, 27 Apr 2022 12:17:31 +0000
Message-ID: <170613.c1110930196@nixpkgs.nixlore.dev>
In-Reply-To: <170613@nixpkgs.nixlore.dev>
References: <170613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170613#issuecomment-1110930196
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe some `ldflags` needs to be set?
https://github.com/xjasonlyu/tun2socks/blob/v2.4.1/Makefile#L13-L15
