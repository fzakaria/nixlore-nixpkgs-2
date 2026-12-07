From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `generators.toPlist` doesn't do XML encoding
Date: Mon, 07 Dec 2026 23:18:40 +0000
Message-ID: <121571.c7499260179@nixpkgs.nixlore.dev>
In-Reply-To: <121571@nixpkgs.nixlore.dev>
References: <121571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121571#issuecomment-7499260179
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.generators.toPlist now has an escape option that XML-escapes keys and strings (escapeXML added in #140356).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
