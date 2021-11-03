From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.python3 has no builtin modules
Date: Wed, 03 Nov 2021 22:45:04 +0000
Message-ID: <138448.c960252316@nixpkgs.nixlore.dev>
In-Reply-To: <138448@nixpkgs.nixlore.dev>
References: <138448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138448#issuecomment-960252316
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or, alternatively, `pkgsStatic.python.withPackages` re-compiles python with more libraries. No idea how to implement it, though.
