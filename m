From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] ghc.withPackages: Add wrapper for ghcide
Date: Thu, 04 Jun 2020 01:28:32 +0000
Message-ID: <89450.r424041063@nixpkgs.nixlore.dev>
In-Reply-To: <89450@nixpkgs.nixlore.dev>
References: <89450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89450#pullrequestreview-424041063
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I haven't actually tried running ghcide from this PR, but given that we have to do a similar thing in this script for other programs like haddock, it seems reasonable that we should do it for ghcide as well.

@maralorn I'll leave this open so that others can review it as well, but if no one responds in a week or so, please feel free to ping me and I'll merge it in.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
