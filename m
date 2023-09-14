From: "flanfly" <flanfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty terminfo
Date: Thu, 14 Sep 2023 15:33:08 +0000
Message-ID: <255121.c1719684633@nixpkgs.nixlore.dev>
In-Reply-To: <255121@nixpkgs.nixlore.dev>
References: <255121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255121#issuecomment-1719684633
X-GitHub-Login: flanfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. `TERM=kitty tmux` does the trick. The xterm-kitty vs kitty thing seems to be an upstream issue.
