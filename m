From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server hangs on some systems, but not on others
Date: Thu, 25 Nov 2021 03:48:59 +0000
Message-ID: <145791.c978799664@nixpkgs.nixlore.dev>
In-Reply-To: <145791@nixpkgs.nixlore.dev>
References: <145791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145791#issuecomment-978799664
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building using stack(1), but it complains that no binary distribution found for my (libc, curses) version.
I tried to rebuild on my hls on my box from Nix sources (substitute = false) with no avail.
