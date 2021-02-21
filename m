From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: set knownVulnerabilities
Date: Sun, 21 Feb 2021 20:29:02 +0000
Message-ID: <113054.c782921033@nixpkgs.nixlore.dev>
In-Reply-To: <113054@nixpkgs.nixlore.dev>
References: <113054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113054#issuecomment-782921033
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems people are still complaining about this on IRC so I've reverted it: e9adbcd0ed69c914568899a73d782323af445b1e

From now on I won't do any work related to `go` on the release branch.

I look forward to seeing someone step up to do backports and maintenance for `go`, etc in stable.
