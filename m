From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: 2.1.12 -> 2.2.0-rc2
Date: Thu, 27 Jul 2023 05:44:15 +0000
Message-ID: <245330.c1652947656@nixpkgs.nixlore.dev>
In-Reply-To: <245330@nixpkgs.nixlore.dev>
References: <245330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245330#issuecomment-1652947656
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. I see the risk. Perhaps we ought to have a zfsBleedingEdge that's gated behind a "you'd better know what you're doing" flag somewhere.

OTOH, more maintenance, so I'm happy leaving this be for now until 2.2 actually is released.
