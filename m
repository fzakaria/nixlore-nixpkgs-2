From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-fuzzy: init at unstable-2020-10-03
Date: Fri, 09 Oct 2020 17:55:11 +0000
Message-ID: <100090.c706322255@nixpkgs.nixlore.dev>
In-Reply-To: <100090@nixpkgs.nixlore.dev>
References: <100090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100090#issuecomment-706322255
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to add https://github.com/jcreinhold/intensity-normalization, which needs scikit-fuzzy, to all-packages.nix, but if more scikit packages aren't desirable then I can perhaps add these to an overlay instead ...?  On the other hand, this package is fairly small, has few dependencies, and the tests run in a few seconds.
