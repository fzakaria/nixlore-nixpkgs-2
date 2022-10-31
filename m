From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtual devices created in pipewire do not show up as audio inputs in qtwebengine-based browsers
Date: Mon, 31 Oct 2022 18:03:43 +0000
Message-ID: <197728.c1297469473@nixpkgs.nixlore.dev>
In-Reply-To: <197728@nixpkgs.nixlore.dev>
References: <197728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197728#issuecomment-1297469473
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so since the mic was working even when video capture is not (and the later does requre it).

However there appears to have been a regression recently, I just bumped my `nixos-unstable` pin just yesterday and now my mic is not working at all in qutebrowser.
