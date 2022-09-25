From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: Fix compatibility for openssl 3
Date: Sun, 25 Sep 2022 20:33:24 +0000
Message-ID: <192930.r1119447990@nixpkgs.nixlore.dev>
In-Reply-To: <192930@nixpkgs.nixlore.dev>
References: <192930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192930#pullrequestreview-1119447990
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ok I read a bit into it and I don't see any other easy solution than to use this flag. And it doesn't seem to bring other problems with it.

@arachnist Could you please add a comment mentioning the upstream issue https://github.com/mastodon/mastodon/issues/17924?
