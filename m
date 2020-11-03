From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud: 19.0.3 -> 19.0.4, 18.0.9 -> 18.0.10
Date: Tue, 03 Nov 2020 10:47:10 +0000
Message-ID: <101923.c721040504@nixpkgs.nixlore.dev>
In-Reply-To: <101923@nixpkgs.nixlore.dev>
References: <101923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101923#issuecomment-721040504
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just verified with git 2.28 that it would cause a merge conflict when using a trivial `git merge`, also both bumps would be in the history probably causing confusion. Not sure if GitHub is smart enough to actually resolve this.
IIRC what you describe only happens during a rebase.
