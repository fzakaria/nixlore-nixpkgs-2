From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-jsonrpc-server: remove ujson version contraint
Date: Mon, 29 Jun 2020 04:44:41 +0000
Message-ID: <91707.c650901481@nixpkgs.nixlore.dev>
In-Reply-To: <91707@nixpkgs.nixlore.dev>
References: <91707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91707#issuecomment-650901481
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could also fix problems like this on the mach-nix end, for sure. But I thought composability is important for nixpkgs.
The proposed change improves the composability without introducing any disadvantages, correct?
I'd rather improve nixpkgs instead of creating my own custom overrides.
