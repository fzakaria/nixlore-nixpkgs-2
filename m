From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Tue, 04 Apr 2023 17:14:06 +0000
Message-ID: <218870.c1496326080@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1496326080
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent half an hour and couldn't get it working with `wrapLisp`. Got into a mess with trying to re-wrap the wrapped package, or not finding a way to unwrap the old wrapper out of the way, and not getting the desired results.

Maybe I'm missing something obvious?
