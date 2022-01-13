From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cozy: remove
Date: Thu, 13 Jan 2022 22:03:09 +0000
Message-ID: <154903.c1012551568@nixpkgs.nixlore.dev>
In-Reply-To: <154903@nixpkgs.nixlore.dev>
References: <154903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154903#issuecomment-1012551568
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps moving it and updating python-aliases.nix to mentioned that it was moved instead? (If it being in `python*Packages` is the issue here)

Go ahead and do that.



> Also, why is it bad that it's not on PyPI? I don't understand that argument

Because `python3Packages.cozy` is supposed to be https://pypi.org/project/Cozy/
