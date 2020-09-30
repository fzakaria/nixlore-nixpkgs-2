From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.1.3 -> 3.2.3; add additional dependencies
Date: Wed, 30 Sep 2020 11:08:09 +0000
Message-ID: <99061.c701322205@nixpkgs.nixlore.dev>
In-Reply-To: <99061@nixpkgs.nixlore.dev>
References: <99061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99061#issuecomment-701322205
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's funny - ofborg labeled the PR with "0: has cleanup" and I'm a bit surprised that aarch64 is not supported, at least now - I don't know if rsync was available to aarch64 before this change...

I'm using rsync on aarch64 without any problems.

I'm a bit skeptical of adding an OpenSSL dependency, but otherwise it looks good to me.
