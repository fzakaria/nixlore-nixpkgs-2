From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened NixOS profile renders external mouse and keyboard unusable
Date: Sun, 27 Feb 2022 19:28:39 +0000
Message-ID: <161964.c1053654656@nixpkgs.nixlore.dev>
In-Reply-To: <161964@nixpkgs.nixlore.dev>
References: <161964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161964#issuecomment-1053654656
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem solved.  Thanks again!

Besides this issue and setting memory allocator back to libc (for firefox), I have experienced no additional adverse effects on my laptop so far.   Disabling SMT also solved the issue of laptop fan npinning up constantly, which is pretty nice :-)
