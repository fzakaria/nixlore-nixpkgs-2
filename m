From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert GHC pyopenssl workarounds
Date: Wed, 29 Jun 2022 11:16:15 +0000
Message-ID: <179506.c1169855423@nixpkgs.nixlore.dev>
In-Reply-To: <179506@nixpkgs.nixlore.dev>
References: <179506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179506#issuecomment-1169855423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand. What do you mean?

I was waiting for https://github.com/NixOS/nixpkgs/commit/68da255beca820648a8361e046efc5523aeba5c0 to happen.



> These commits can be reverted when ghc evaluates and builds on aarch64-darwin with a normal `sphinx` build.

Was fixed in https://github.com/NixOS/nixpkgs/pull/179159
