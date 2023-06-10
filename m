From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Sat, 10 Jun 2023 13:10:23 +0000
Message-ID: <215316.c1585657561@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1585657561
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There doesn't seem to be a lot of movement on the bug linked above. Since the plan is to keep both transmission 3 and 4 around anyway, could we merge this but perhaps keep 3.0 as the default? I am personally looking to upgrade because of the performance improvements realized in 4.0. (I also don't know how common it is to skip downloading files, and the condition of zero-sized files having to be in the torrent as well makes it a rare-enough occurrence I would guess.)

Also, [4.0.3](https://github.com/transmission/transmission/releases/tag/4.0.3) got released a few weeks ago.
