From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sat, 23 Jul 2022 04:27:49 +0000
Message-ID: <182405.c1193057128@nixpkgs.nixlore.dev>
In-Reply-To: <182405@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#issuecomment-1193057128
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just gonna wait on CI to pass, thanks for your patience (and hopefully you learned some Git along the way!).

Out of curiosity, did you do anything different while rebasing? If you squash a commit into another via the `fixup` command, that usually retains the timestamp info on the previous commit, but it seems that your package addition commit got a new timestamp. (It doesn't matter, I'm just curious for whatever reason.)
