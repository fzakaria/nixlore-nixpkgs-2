From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] X11 fractional scaling patch for gnome-control-center and mutter #137549
Date: Mon, 13 Sep 2021 15:09:14 +0000
Message-ID: <137556.c918290819@nixpkgs.nixlore.dev>
In-Reply-To: <137556@nixpkgs.nixlore.dev>
References: <137556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137556#issuecomment-918290819
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may check the code, these patches do nothing when fractional scaling setting is disabled.

source: https://bugs.launchpad.net/ubuntu/+source/mutter/+bug/1820850

> Note that the feature is behind an experimental gsettings key and the code has no impact on the rendering for users who don't enable it, which means it shouldn't be too risk. It's available as a opt-in for those who want to test it.
