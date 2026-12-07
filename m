From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dangling symlinks are not currently detected
Date: Mon, 07 Dec 2026 22:16:35 +0000
Message-ID: <107782.c7497861819@nixpkgs.nixlore.dev>
In-Reply-To: <107782@nixpkgs.nixlore.dev>
References: <107782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107782#issuecomment-7497861819
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #370750 ("stdenv: add no-broken-symlinks hook") makes builds fail on dangling symlinks.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
