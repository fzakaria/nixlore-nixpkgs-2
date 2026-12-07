From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect support for `mkstemp` family of functions
Date: Mon, 07 Dec 2026 23:17:53 +0000
Message-ID: <155154.c7499243273@nixpkgs.nixlore.dev>
In-Reply-To: <155154@nixpkgs.nixlore.dev>
References: <155154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155154#issuecomment-7499243273
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #155519 (merged 2022-01-21), which added mkstemp/mkostemp/mkstemps/mkostemps/mkdtemp/mktemp wrappers to libredirect.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
