From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slither-analyzer: 0.6.14 -> 0.7.0
Date: Sun, 10 Jan 2021 13:56:53 +0000
Message-ID: <108610.c757480496@nixpkgs.nixlore.dev>
In-Reply-To: <108610@nixpkgs.nixlore.dev>
References: <108610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108610#issuecomment-757480496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 I don’t think those are new build failures, it failed before this PR. One thing we could do to fix macOS build is to default withSolc to be false on darwin.

that would be fine for me. Please add a comment that solc fails to build or something.
