From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Sun, 28 Feb 2021 19:28:48 +0000
Message-ID: <114628.c787508079@nixpkgs.nixlore.dev>
In-Reply-To: <114628@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#issuecomment-787508079
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adopted the fixups from @lourkeur and @SuperSandro2000 . Not sure why the homepage is forbidden in the ofborg checks.

That's not the homepage that's the `builtins.fetchGit` we both told you about. It's github, not justine.lol.
