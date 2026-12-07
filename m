From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: Network interface lost after exiting from an attached container
Date: Mon, 07 Dec 2026 22:20:30 +0000
Message-ID: <130031.c7497955863@nixpkgs.nixlore.dev>
In-Reply-To: <130031@nixpkgs.nixlore.dev>
References: <130031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130031#issuecomment-7497955863
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out in this [comment](https://github.com/NixOS/nixpkgs/issues/130031#issuecomment-878841766), this is rootless (slirp) networking in Podman itself and belongs in the Podman repository.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
