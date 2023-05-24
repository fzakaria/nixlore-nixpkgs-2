From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PGP is broken for yubikey
Date: Wed, 24 May 2023 16:07:29 +0000
Message-ID: <233638.c1561480610@nixpkgs.nixlore.dev>
In-Reply-To: <233638@nixpkgs.nixlore.dev>
References: <233638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233638#issuecomment-1561480610
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current gpg setup uses pcscd and I have `disableCcid` set for `programs.gpg.scdaemonSettings`. This, I think, became necessary in gpg 2.3.
