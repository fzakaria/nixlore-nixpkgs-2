From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell: haskell.lib.composable init and switch
Date: Fri, 05 Nov 2021 14:16:32 +0000
Message-ID: <142940.c961931447@nixpkgs.nixlore.dev>
In-Reply-To: <142940@nixpkgs.nixlore.dev>
References: <142940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142940#issuecomment-961931447
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The old `lib` has always been defined in terms of `compose`, I hope this is OK.

Ah, I didn’t see that. It has the disadvantage that the history gets a bit mangled, but personally I don’t care which way around it is.
