From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpra: toolbox is non-functional
Date: Mon, 07 Dec 2026 15:47:15 +0000
Message-ID: <96035.c7487510975@nixpkgs.nixlore.dev>
In-Reply-To: <96035@nixpkgs.nixlore.dev>
References: <96035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96035#issuecomment-7487510975
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked with xpra 7.0 on current master: the toolbox now runs `xpra example <name>` through the wrapped binary, and `xpra example bell` starts without ModuleNotFoundError.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
