From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship prompt failing to build on MacOs
Date: Wed, 13 Apr 2022 23:04:17 +0000
Message-ID: <160876.c1098559459@nixpkgs.nixlore.dev>
In-Reply-To: <160876@nixpkgs.nixlore.dev>
References: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1098559459
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and asked upstream to make it optional again. They were cool about it.
I'm testing the build without the notify feature on my local.
you might want to check that all is good with https://github.com/NixOS/nixpkgs/pull/168558
happy to change things when we have found the problem (although I wouldn't personally spend too much time on it, it doesn't look like an easy solution).
