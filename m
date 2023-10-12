From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to start, wrong permissions on bootstrap.tar.xz
Date: Thu, 12 Oct 2023 04:38:10 +0000
Message-ID: <251811.c1758898623@nixpkgs.nixlore.dev>
In-Reply-To: <251811@nixpkgs.nixlore.dev>
References: <251811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251811#issuecomment-1758898623
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm struggling to find why my steam install insists to use `~/.steam`. Everything that would determine this is at the defaults. *shrug* I'm guessing that fix is needed. I'll post a PR with the change proposed above.
