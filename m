From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Sun, 08 Jan 2023 20:52:55 +0000
Message-ID: <206559.c1374924778@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1374924778
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @viraptor Can you try moving all Musescore-related dotfiles like `~/.config/MuseScore` away temporarily, and see if the issue persists?

I too encountered unreproducible crashes that were fixed after I removed that directory. Worth a try.
