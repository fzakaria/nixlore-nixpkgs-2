From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-{,bin-}unwrapped: 114.0.2 -> 115.0
Date: Sat, 08 Jul 2023 08:09:18 +0000
Message-ID: <241463.c1626905114@nixpkgs.nixlore.dev>
In-Reply-To: <241463@nixpkgs.nixlore.dev>
References: <241463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241463#issuecomment-1626905114
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt  with upgrade to 115 timezone issue is back

what do you think about wrapping firefox in `TZ=":/etc/localtime"` ?
