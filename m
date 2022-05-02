From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Mon, 02 May 2022 08:55:09 +0000
Message-ID: <143134.c1114635772@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-1114635772
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my point of view, there aren't any outstanding issues left, so to me it looks like it's good to merge.
Test coverage could be greatly improved for sure, but I'd like to keep that out of the scope of this PR. It's already better than many tests in tree, that just wait for the systemd unit.

What do you think, y'all? If anybody is willing to merge this, I'll squash the PR into two commits (one for package, one for the module).
