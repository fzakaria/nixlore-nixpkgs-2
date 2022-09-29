From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: do not remove regexp/syntax/make_perl_groups.pl
Date: Thu, 29 Sep 2022 12:29:49 +0000
Message-ID: <193493.c1262208223@nixpkgs.nixlore.dev>
In-Reply-To: <193493@nixpkgs.nixlore.dev>
References: <193493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193493#issuecomment-1262208223
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I don’t see `bash make.bash` as a workaround, that’s how I’ve been building Go releases for years. That said, I’m fine with dropping that part of the PR, Nixpkgs is flexible enough so I can keep doing things how I’m used to on my machines without forcing my opinions on others.
