From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tor-browser] Proxy server refusing connections
Date: Fri, 13 Oct 2023 09:54:47 +0000
Message-ID: <219750.c1761242441@nixpkgs.nixlore.dev>
In-Reply-To: <219750@nixpkgs.nixlore.dev>
References: <219750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219750#issuecomment-1761242441
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR for Tor Browser 13 removes the current workaround again, because it seems the issue was fixed upstream:
https://github.com/NixOS/nixpkgs/pull/256934

I would be grateful if some of you could give this a try and report if it's still working (or working again).
