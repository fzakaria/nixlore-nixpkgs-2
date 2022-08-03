From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-merge: support aarch64-linux
Date: Wed, 03 Aug 2022 17:31:06 +0000
Message-ID: <184024.c1204266369@nixpkgs.nixlore.dev>
In-Reply-To: <184024@nixpkgs.nixlore.dev>
References: <184024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184024#issuecomment-1204266369
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to use the same packaging style as Sublime Text does.

Yeah, I peeked there, but in the end I decided passing in the hashes dict is nicer than the ad-hoc parameters in the sublime text derivation, if that's what you refer to.
