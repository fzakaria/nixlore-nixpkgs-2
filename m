From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undocumented: Mailspring requires `gnome-keyring.enable = true;`
Date: Sun, 28 Mar 2021 09:04:39 +0000
Message-ID: <102637.c808868538@nixpkgs.nixlore.dev>
In-Reply-To: <102637@nixpkgs.nixlore.dev>
References: <102637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102637#issuecomment-808868538
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where would be the appropriate place to write some docs that inform users they need a keyring service enabled for Mailspring to work?

The manual has a few sections for certain packages at `doc/builders/packages/`. Hopefully when our docs will get better (https://github.com/NixOS/rfcs/pull/72) such information will be more discoverable.
