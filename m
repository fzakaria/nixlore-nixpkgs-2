From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] hugo: 0.85.0 -> 0.86.0
Date: Sat, 11 Sep 2021 22:20:14 +0000
Message-ID: <131322.c917493840@nixpkgs.nixlore.dev>
In-Reply-To: <131322@nixpkgs.nixlore.dev>
References: <131322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131322#issuecomment-917493840
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that the author uses unstable now and noone else asked for this, I'm going to close this (one PR less in the queue).

That said, I think that arguing in backport PRs for small leaf-packages about backport policies doesn't help anybody and only cause more confusion. Yes, we have a rather "liberal" backporting-policy, but if we want to change that (I'm not totally opposed to that), we should do it in a different fashion, such as an RFC or at least a Discourse thread.
