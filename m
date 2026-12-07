From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create-elm-app doesn't work out of the box (fails to copy read-only directory)
Date: Mon, 07 Dec 2026 22:21:52 +0000
Message-ID: <126916.c7497987822@nixpkgs.nixlore.dev>
In-Reply-To: <126916@nixpkgs.nixlore.dev>
References: <126916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126916#issuecomment-7497987822
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`elmPackages.create-elm-app` was removed in PR #461751 because it had no release since December 2020; it now throws.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
