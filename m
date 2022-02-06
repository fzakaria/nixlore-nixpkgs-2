From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 06 Feb 2022 18:43:42 +0000
Message-ID: <131891.c1030890368@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-1030890368
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry I don't have much experience using hooks, maybe `makeDarwinApplication` would be self explanatory if I was, but can you help me understand how it would be used in a derivation? Just a rough explanation is enough, if you're following a pattern that already exists in nixpkgs you can reference that and I'll go look it up.

I've simplified `makeDarwinApplication` so that it should be easier to understand now. See above comment as to when each of the different functions should be used. I can still provide an example of that helps?
