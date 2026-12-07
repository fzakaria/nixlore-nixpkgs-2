From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps: git fetch not working on specific lockfile
Date: Mon, 07 Dec 2026 22:23:16 +0000
Message-ID: <144200.c7498019936@nixpkgs.nixlore.dev>
In-Reply-To: <144200@nixpkgs.nixlore.dev>
References: <144200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144200#issuecomment-7498019936
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master, fetchYarnDeps fetches every dependency of the yarn.lock from this issue, including the git ones; only the expected fakeHash mismatch remains.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
