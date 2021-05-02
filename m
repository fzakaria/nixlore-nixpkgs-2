From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim, neovimUtils, neovim-qt: drop python2 support
Date: Sun, 02 May 2021 16:42:42 +0000
Message-ID: <121339.c830836834@nixpkgs.nixlore.dev>
In-Reply-To: <121339@nixpkgs.nixlore.dev>
References: <121339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121339#issuecomment-830836834
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added three asserts/throws, can you check whether that is sufficient?

Also extended the release notes for vims python2 support drop with neovim.

Both as fixups, will squash them before merge.
