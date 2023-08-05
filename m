From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gql: add Security framework dependency on darwin
Date: Sat, 05 Aug 2023 22:13:19 +0000
Message-ID: <247398.c1666622764@nixpkgs.nixlore.dev>
In-Reply-To: <247398@nixpkgs.nixlore.dev>
References: <247398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247398#issuecomment-1666622764
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened #247408 to add back libgit2 1.6 like we did for 1.5 and 1.3, so packages like this can still link to libgit2, and `Security` should no longer be required
