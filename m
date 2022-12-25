From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcb: shadow hardening
Date: Sun, 25 Dec 2022 21:47:51 +0000
Message-ID: <109457.c1364742631@nixpkgs.nixlore.dev>
In-Reply-To: <109457@nixpkgs.nixlore.dev>
References: <109457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1364742631
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there's no request type in nscd protocol to ask for shadow database entries.

Is the passwd database not sufficient?
