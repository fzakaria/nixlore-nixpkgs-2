From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: vector support for darwin, leveldb has regressed in 0.12.x
Date: Mon, 07 Dec 2026 22:16:42 +0000
Message-ID: <116574.c7497864796@nixpkgs.nixlore.dev>
In-Reply-To: <116574@nixpkgs.nixlore.dev>
References: <116574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116574#issuecomment-7497864796
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #116017 ("vector: 0.10.0 -> 0.12.1") dropped the leveldb dependency, and vector builds on all platforms again.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
