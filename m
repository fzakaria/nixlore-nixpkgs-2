From: "eblechschmidt" <eblechschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: vendoring doesn't copy C sources
Date: Thu, 12 May 2022 19:03:32 +0000
Message-ID: <89128.c1125327800@nixpkgs.nixlore.dev>
In-Reply-To: <89128@nixpkgs.nixlore.dev>
References: <89128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89128#issuecomment-1125327800
X-GitHub-Login: eblechschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euank I found a (more complex) workaround before but your solution works as good. I think my problem was that I was running into caching "problems" that came from my lack of knowledge how nix works.
