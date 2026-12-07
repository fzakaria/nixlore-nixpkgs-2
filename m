From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia drivers fail to install
Date: Mon, 07 Dec 2026 23:18:25 +0000
Message-ID: <205125.c7499254774@nixpkgs.nixlore.dev>
In-Reply-To: <205125@nixpkgs.nixlore.dev>
References: <205125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205125#issuecomment-7499254774
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A maintainer could not reproduce the build failure on 5528350186a; the remaining /proc/cmdline sandbox impurity is a Nix issue rather than a nixpkgs one.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
