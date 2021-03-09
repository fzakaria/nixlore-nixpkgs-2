From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compiling for Windows on Darwin fails at mcfgthreads
Date: Tue, 09 Mar 2021 19:33:54 +0000
Message-ID: <97214.c794350424@nixpkgs.nixlore.dev>
In-Reply-To: <97214@nixpkgs.nixlore.dev>
References: <97214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97214#issuecomment-794350424
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just opened pull request #115603 to suggest my fix. With this, I can build a Windows cross-compiler on Darwin.
