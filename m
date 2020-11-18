From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix GHC bootstrap in pkgsMusl and include patch for binutils/16177
Date: Wed, 18 Nov 2020 02:51:13 +0000
Message-ID: <103183.c729342329@nixpkgs.nixlore.dev>
In-Reply-To: <103183@nixpkgs.nixlore.dev>
References: <103183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103183#issuecomment-729342329
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 Oh, also, I couldn't quite understand from your PR message, but what are a few specific derivations that this PR should get building (that were not buildable before).  It should only be armv7/musl/haskell-related stuff, right?
