From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyyaml: 5.4.1.1 -> 6.0
Date: Wed, 15 Dec 2021 22:14:02 +0000
Message-ID: <145807.c995255403@nixpkgs.nixlore.dev>
In-Reply-To: <145807@nixpkgs.nixlore.dev>
References: <145807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145807#issuecomment-995255403
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Bisected another failure down to this bump on `staging`: `lirc`
> 
> We could apply https://sourceforge.net/p/lirc/git/merge-requests/39/

Sounds good. Proposed possible fix as https://github.com/NixOS/nixpkgs/pull/150902
