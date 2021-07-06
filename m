From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 300x regression in binutils `strip` performance
Date: Tue, 06 Jul 2021 20:51:18 +0000
Message-ID: <129467.c875072684@nixpkgs.nixlore.dev>
In-Reply-To: <129467@nixpkgs.nixlore.dev>
References: <129467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129467#issuecomment-875072684
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not related, but FreeBSD also had a performance regression in `strip`:

> Strip is enormously slow when operating on Haskell binaries 

https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=234949
