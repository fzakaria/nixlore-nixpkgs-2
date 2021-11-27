From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.11] nixStable: 2.4 -> 2.3.16
Date: Sat, 27 Nov 2021 18:15:08 +0000
Message-ID: <147511.r817150968@nixpkgs.nixlore.dev>
In-Reply-To: <147511@nixpkgs.nixlore.dev>
References: <147511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147511#pullrequestreview-817150968
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't see any good option besides moving forward with this. I can wait a bit before merging to let some others give their input, but having a Nix which requires experimental features in a stable OS release in order to function without buggy, surprising, or annoying behavior doesn't seem tenable.

I think, by the next release, we should have a few patch releases to help fix up the 2.4 line, and hopefully we can bump it by then. For now, I feel this is the best move.

Reviewed-by: nrdxp <nrdxp@users.noreply.github.com>
