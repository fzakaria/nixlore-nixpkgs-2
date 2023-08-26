From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] codon: 0.16.1 -> 0.16.3 + fixes
Date: Sat, 26 Aug 2023 17:36:56 +0000
Message-ID: <241723.r1596962450@nixpkgs.nixlore.dev>
In-Reply-To: <241723@nixpkgs.nixlore.dev>
References: <241723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241723#pullrequestreview-1596962450
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There probably is some solution for this (maybe `buildFHSEnv`?) but I don't see why it should hold up the update. Tested the new set of commits on `x86_64-linux` & LGTM

Reviewed-by: fin444 <fin444@users.noreply.github.com>
