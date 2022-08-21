From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: fix jvm compatibility, startup crashes and sound, add passthru.updateScript
Date: Sun, 21 Aug 2022 19:57:31 +0000
Message-ID: <181422.c1221610848@nixpkgs.nixlore.dev>
In-Reply-To: <181422@nixpkgs.nixlore.dev>
References: <181422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181422#issuecomment-1221610848
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been using it to play vanilla for weeks. Sometimes I get a memory-leak warning on start, but nothing bad has come of it yet.

I got that semi-frequently when playing Starsector from the unmodified upstream package under a FHS env, so that's likely not caused by any of the tweaks in the Nix derivation.
