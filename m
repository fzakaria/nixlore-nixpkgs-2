From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: increase inotify user instances
Date: Sun, 13 Jun 2021 20:54:42 +0000
Message-ID: <112472.c860268869@nixpkgs.nixlore.dev>
In-Reply-To: <112472@nixpkgs.nixlore.dev>
References: <112472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112472#issuecomment-860268869
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with increasing it globally. I'm closing this PR in favor of #126777, and I can come back with an updated PR if we do decide to do it per-package instead.

Thanks for digging into this and figuring out a better solution, @blaggacao!
