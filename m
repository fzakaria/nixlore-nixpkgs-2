From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc build dependency, Data.Digest.Pure.SHA, is broken on i686-linux
Date: Sat, 11 Sep 2021 02:04:34 +0000
Message-ID: <136802.c917319225@nixpkgs.nixlore.dev>
In-Reply-To: <136802@nixpkgs.nixlore.dev>
References: <136802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136802#issuecomment-917319225
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kisik21 There are not many people testing Haskell-related stuff on i686-linux.

If you (or anyone else) want to figure out and send a fix for this, we would likely merge it.   But I imagine it is unlikely one of the Haskell maintainers here in Nixpkgs will look into this.
