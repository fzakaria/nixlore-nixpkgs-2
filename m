From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `reanimate-svg` Haskell package is broken due to failing tests
Date: Mon, 07 Dec 2026 23:20:26 +0000
Message-ID: <153078.c7499297802@nixpkgs.nixlore.dev>
In-Reply-To: <153078@nixpkgs.nixlore.dev>
References: <153078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153078#issuecomment-7499297802
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reanimate-svg tests now get freefont_ttf and pango (pkgs/development/haskell-modules/configuration-nix.nix), and reanimate was unbroken in #475922.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
