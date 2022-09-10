From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.mkCoqDerivation: add a lib.overrideCoqDerivation function
Date: Sat, 10 Sep 2022 22:43:03 +0000
Message-ID: <188766.c1242815240@nixpkgs.nixlore.dev>
In-Reply-To: <188766@nixpkgs.nixlore.dev>
References: <188766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188766#issuecomment-1242815240
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agreed that adding such a function makes sense. Shouldn't it be mentioned in https://nixos.org/manual/nixpkgs/unstable/#sec-language-coq?

Yeah, that sounds like a good idea.

This PR should be ready to go, so how about we merge it in, and then I'll send a follow-up PR updating the Coq section of the Nixpkgs manual with an explanation of this `overrideCoqDerivation` function.
