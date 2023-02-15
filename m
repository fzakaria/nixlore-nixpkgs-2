From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: add ruby-3.2
Date: Wed, 15 Feb 2023 22:10:38 +0000
Message-ID: <210252.c1432112060@nixpkgs.nixlore.dev>
In-Reply-To: <210252@nixpkgs.nixlore.dev>
References: <210252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210252#issuecomment-1432112060
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly no, I haven't had the time for it yet.

I was able to use @bobvanderlinden's flake config for some quick ruby 3.2 work, but it's a little less ergonomic than I'm used to, since unless I'm doing something wrong, updating gems with it requires commenting out `gems` from flake.nix temporarily.
