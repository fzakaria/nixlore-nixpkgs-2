From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptpad version 4.7.0 is out, but nixpkgs' is at 3.20.1
Date: Mon, 16 Aug 2021 13:57:42 +0000
Message-ID: <128154.c899532779@nixpkgs.nixlore.dev>
In-Reply-To: <128154@nixpkgs.nixlore.dev>
References: <128154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128154#issuecomment-899532779
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking about exactly the same thing.
I'm checking how easy it would be to merge those reverse-proxy configurations.
If you enable the flag then it just adds to your configuration instead of overwritting it.

I've added a discussion about it. https://github.com/ngi-nix/summer-of-nix/discussions/42
I couldn't find it anywhere else in the nixpkgs repo, but there might be some prior art on this.
