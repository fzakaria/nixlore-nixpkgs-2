From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spidermonkey_*: updates and cleanup
Date: Sat, 09 Oct 2021 11:43:08 +0000
Message-ID: <141056.r775571966@nixpkgs.nixlore.dev>
In-Reply-To: <141056@nixpkgs.nixlore.dev>
References: <141056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141056#pullrequestreview-775571966
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The updates and addition of esr91 look good. (On autoconf I would use spidermonkey-embedding-examples' next branch as a reference to review this but it doesn't seem to include anything about using the included autoconf so I don't know how to review that. I think that documentation may need to be added in [ embedding examples bug 41]( https://github.com/mozilla-spidermonkey/spidermonkey-embedding-examples/issues/41) )

Reviewed-by: lostnet <lostnet@users.noreply.github.com>
