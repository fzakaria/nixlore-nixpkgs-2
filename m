From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.11] nghttp2: 1.49.0 -> 1.51.0
Date: Mon, 12 Dec 2022 22:58:22 +0000
Message-ID: <205776.c1347457589@nixpkgs.nixlore.dev>
In-Reply-To: <205776@nixpkgs.nixlore.dev>
References: <205776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205776#issuecomment-1347457589
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah sure, I'm not certain what the procedure is for backports.

my reasoning was, that it breaks at least www.nginx.com and I suspect it would break some other random sites we dont know about.
