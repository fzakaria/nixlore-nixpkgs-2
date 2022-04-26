From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package SILE with a different Lua interpreter
Date: Tue, 26 Apr 2022 09:56:27 +0000
Message-ID: <138420.c1109595598@nixpkgs.nixlore.dev>
In-Reply-To: <138420@nixpkgs.nixlore.dev>
References: <138420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138420#issuecomment-1109595598
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alerque Do you wish to make `sile`'s default Lua interpreter to 5.4? That's easy to be done with a patch as mentioned in my previous comment. Regarding the documentation, NixOS has general documentation regarding how to override packages, which require users to read the sources of Nixpkgs to do so.
