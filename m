From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-actions executable updated itself
Date: Mon, 05 Sep 2022 17:12:15 +0000
Message-ID: <187009.c1237320469@nixpkgs.nixlore.dev>
In-Reply-To: <187009@nixpkgs.nixlore.dev>
References: <187009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187009#issuecomment-1237320469
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I also have this patch in my NixOS overlays.

When did you put this patch in your overlays? Do you have automation to keep up with upstream releases in your local deploys, or you just keep an eye out and manually update ASAP?

> Another possible solution is to let this run in an FHS environment and update itself.

Or run `Ubuntu`, but neither of those options sounds appealing 😉
