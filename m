From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: allow to build without python bindings
Date: Wed, 17 Aug 2022 17:27:09 +0000
Message-ID: <186527.c1218302483@nixpkgs.nixlore.dev>
In-Reply-To: <186527@nixpkgs.nixlore.dev>
References: <186527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186527#issuecomment-1218302483
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah sorry the second commit was made in order to reduce the rebuilds to zero (so ofborg would remove the "red oval of shame" from my PR), and then the third commit reverted some parts of the second commit that turned out not to be necessary.

In any event: squashed.
