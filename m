From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Sun, 03 Oct 2021 09:32:29 +0000
Message-ID: <136909.c932897496@nixpkgs.nixlore.dev>
In-Reply-To: <136909@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#issuecomment-932897496
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `literalDocBook`? Should that be `literalDocbook`?

DocBook likes to be in camelcase. I was a bit wrong to lowercase it.

>  I also went ahead and implemented literalDocBook.

Does this carry over to nixos-search? Maybe @garbas knows how that should work.
