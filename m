From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonInterpreters.graalpython37: remove
Date: Mon, 25 Apr 2022 19:24:59 +0000
Message-ID: <170288.c1108951866@nixpkgs.nixlore.dev>
In-Reply-To: <170288@nixpkgs.nixlore.dev>
References: <170288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170288#issuecomment-1108951866
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we add an alias for it? If not easily we can skip that.

I didn't find a way to do it. The alias in `pythonPackages` will not work, so there doesn't seem to be a way to use it.

Not that I think people will care. This package is broken for at least 1 year already.
