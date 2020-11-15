From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Sun, 15 Nov 2020 20:20:37 +0000
Message-ID: <102662.c727630126@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-727630126
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we squash any commits?
`tzdata` was applied/reverted/applied. Thunderbird timeout was applied/reverted. `postgresql: Fix timetz test failure` 2× can be squashed into one.
That seems to be all the cleanup that can be done, if desired.
