From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.4.1 -> 2.4.2
Date: Wed, 09 Sep 2020 16:22:58 +0000
Message-ID: <97370.c689671534@nixpkgs.nixlore.dev>
In-Reply-To: <97370@nixpkgs.nixlore.dev>
References: <97370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97370#issuecomment-689671534
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's different sure, but what exactly is weird? Please note that gtk2 is dead and everything that supports gtk3 _will_ be moved over.
> @peterhoeg the dropdowns in the toolbar line beginning with "ALSA" seem to be truncated.

Not only truncated. Widgets and corresponding areas reacting on mouse clicks seem to be misaligned. That's not fatal, but feels very confusing.
