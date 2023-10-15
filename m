From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvfb-run: only set fontconfig if not specified
Date: Sun, 15 Oct 2023 19:23:27 +0000
Message-ID: <260841.c1763481460@nixpkgs.nixlore.dev>
In-Reply-To: <260841@nixpkgs.nixlore.dev>
References: <260841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260841#issuecomment-1763481460
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I hoped that as you have changed the GHA YAML file, maybe you have seen before a similar bug where _just_ manual rerun doesn't help. OK, I guess a force-push (even a trivial one) is the next thing to try… @tropf will you do this so there is no author/committer/pusher confusion?
