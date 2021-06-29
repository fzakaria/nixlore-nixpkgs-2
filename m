From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ansible-core: fix ansible-galaxy
Date: Tue, 29 Jun 2021 18:40:52 +0000
Message-ID: <128636.c870827628@nixpkgs.nixlore.dev>
In-Reply-To: <128636@nixpkgs.nixlore.dev>
References: <128636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128636#issuecomment-870827628
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that's not possible/desired in `python-modules/`?

Oops, my bad. Overriding Python dependencies of `pythonPackages` is not allowed, sorry.
