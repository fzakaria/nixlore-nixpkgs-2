From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: fix build on clang 16
Date: Mon, 19 Jun 2023 13:23:46 +0000
Message-ID: <235505.r1486233475@nixpkgs.nixlore.dev>
In-Reply-To: <235505@nixpkgs.nixlore.dev>
References: <235505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235505#pullrequestreview-1486233475
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm keeping my eye on this. However, [it's looking like the 1.23 release of Groff might not be far off](https://lists.gnu.org/archive/html/groff/2023-06/msg00119.html) and I'm hopeful we can avoid carrying the big patch ourselves.

I consider waiting for the next release feasible until such time as this becomes a true blocker.
