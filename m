From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: config.wine.build referenced in all-packages but no module for it
Date: Mon, 07 Dec 2026 22:15:45 +0000
Message-ID: <114279.c7497841388@nixpkgs.nixlore.dev>
In-Reply-To: <114279@nixpkgs.nixlore.dev>
References: <114279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114279#issuecomment-7497841388
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answered in this [comment](https://github.com/NixOS/nixpkgs/issues/114279#issuecomment-785458163): `wine.build` is a nixpkgs config option, so on NixOS it goes under `nixpkgs.config`, not under the NixOS options.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
