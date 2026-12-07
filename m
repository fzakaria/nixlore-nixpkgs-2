From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macemu/sheepshaver: "You don't have ANSI C header files."
Date: Mon, 07 Dec 2026 22:17:33 +0000
Message-ID: <116615.c7497885623@nixpkgs.nixlore.dev>
In-Reply-To: <116615@nixpkgs.nixlore.dev>
References: <116615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116615#issuecomment-7497885623
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing build comes from an out-of-tree expression: macemu/SheepShaver is not packaged in nixpkgs.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
