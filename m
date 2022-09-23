From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Fri, 23 Sep 2022 04:02:37 +0000
Message-ID: <192197.c1255776256@nixpkgs.nixlore.dev>
In-Reply-To: <192197@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#issuecomment-1255776256
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemdSupport ? systemd.meta.canBuild

> indeed, we used to have something like that. Not sure why it was removed.

I assume you mean something other than `meta.platforms` and `meta.broken`.

Can you be more specific or give me a pointer or search term for the no-longer-existing feature?  I would like to learn from it.
