From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 07 Jul 2021 10:13:09 +0000
Message-ID: <127736.c875478373@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-875478373
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andychu Thanks again for your comment!
I've been running under `/bin/osh -x -O strict:all` and that was probably why some stuff where changed. I'm going to just try running it with `-O oil:basic` and see if it changes for the better. I guess trying to run it under strict is a little overoptimistic for now. I'll cc you in the next PR!
